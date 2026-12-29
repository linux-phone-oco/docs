//! The host's side: make the initramfs from this very program, boot it once per scenario and
//! judge what it said.

use std::fs;
use std::io;
use std::path::Path;
use std::process::Command;

use crate::probes::Offsets;
use crate::Scenario;

/// A newc cpio archive with this program as /init and the console node.
fn initramfs(init: &[u8]) -> Vec<u8> {
    let mut out = Vec::new();
    let mut entry = |ino: u32, name: &str, mode: u32, rdev: (u32, u32), data: &[u8]| {
        let fields = [
            ino,
            mode,
            0,
            0,
            1,
            0,
            data.len() as u32,
            0,
            0,
            rdev.0,
            rdev.1,
            name.len() as u32 + 1,
            0,
        ];
        out.extend_from_slice(b"070701");
        for field in fields {
            out.extend_from_slice(format!("{field:08x}").as_bytes());
        }
        out.extend_from_slice(name.as_bytes());
        out.push(0);
        out.resize(out.len().next_multiple_of(4), 0);
        out.extend_from_slice(data);
        out.resize(out.len().next_multiple_of(4), 0);
    };
    entry(1, "dev", 0o040_755, (0, 0), &[]);
    entry(2, "dev/console", 0o020_600, (5, 1), &[]);
    entry(3, "init", 0o100_755, (0, 0), init);
    entry(0, "TRAILER!!!", 0, (0, 0), &[]);
    out
}

/// A field's offset in the built kernel, as pahole reads it from the debug information.
fn offset(vmlinux: &Path, structure: &str, field: &str) -> io::Result<u64> {
    let out = Command::new("pahole")
        .arg("-C")
        .arg(structure)
        .arg(vmlinux)
        .output()?;
    let text = String::from_utf8_lossy(&out.stdout);
    let wanted = |name: &str| name.split('[').next() == Some(field);
    text.lines()
        .find_map(|line| {
            let (decl, comment) = line.split_once("/*")?;
            let name = decl.trim().strip_suffix(';')?.split_whitespace().last()?;
            wanted(name.trim_start_matches('*'))
                .then(|| comment.split_whitespace().next()?.parse().ok())?
        })
        .ok_or_else(|| io::Error::other(format!("pahole gives no offset of {structure}.{field}")))
}

fn offsets(vmlinux: &Path) -> io::Result<String> {
    let list = Offsets::FIELDS
        .iter()
        .map(|(s, f)| offset(vmlinux, s, f).map(|o| o.to_string()))
        .collect::<io::Result<Vec<_>>>()?;
    Ok(list.join(","))
}

fn boot(kernel: &Path, initrd: &Path, scenario: Scenario, offsets: &str) -> io::Result<Boot> {
    let cmdline = format!(
        "console=ttyS0 loglevel=8 panic=-1 usbcore.autosuspend=-1 scenario={} offsets={offsets}",
        scenario.name()
    );
    let kvm = Path::new("/dev/kvm").exists();
    let out = Command::new("timeout")
        .args([
            "-k",
            "10",
            "120",
            "qemu-system-x86_64",
            "-m",
            "512",
            "-smp",
            "2",
        ])
        .args(if kvm {
            &["-enable-kvm", "-cpu", "host"][..]
        } else {
            &[]
        })
        .args([
            "-nographic",
            "-no-reboot",
            "-nic",
            "none",
            "-append",
            &cmdline,
        ])
        .arg("-kernel")
        .arg(kernel)
        .arg("-initrd")
        .arg(initrd)
        .output()?;
    Ok(Boot {
        console: String::from_utf8_lossy(&out.stdout).replace('\r', ""),
        qemu: format!(
            "{} {}",
            out.status,
            String::from_utf8_lossy(&out.stderr).trim()
        ),
    })
}

struct Boot {
    console: String,
    /// How QEMU ended and what it said, for a run that did not get to its end.
    qemu: String,
}

/// The gadget was suspended and then connected with no resume between, by the probe trace.
fn connected_while_suspended(console: &str) -> bool {
    let mut suspended = false;
    console
        .lines()
        .filter(|l| l.starts_with("TRACE "))
        .any(|l| {
            if l.contains(" gether_suspend: ") {
                suspended = true;
            } else if l.contains(" gether_resume: ") {
                suspended = false;
            }
            suspended && l.contains(" gether_connect: ")
        })
}

/// Pass or fail of a run that happened; an error for one that says nothing about the fault.
/// A result line that is missing or cut counts as a fail.
fn judge(scenario: Scenario, console: &str) -> Result<bool, &'static str> {
    if console.contains("GUEST ERROR") {
        return Err("the guest could not set the scenario up");
    }
    if !console.contains("GUEST done") {
        return Err("the guest did not get to its end");
    }
    if scenario.sets_up_the_fault() && !connected_while_suspended(console) {
        return Err("the trace shows no connect after a suspend without a resume");
    }
    Ok(scenario.results().iter().all(|label| {
        let arrived = format!("RESULT {label} gadget-to-host=ok host-to-gadget=ok");
        console.lines().any(|l| l.starts_with(&arrived))
    }))
}

/// Runs the scenarios; true when all pass.
pub fn run(kernel: &Path, vmlinux: &Path, logs: &Path, scenarios: &[Scenario]) -> io::Result<bool> {
    fs::create_dir_all(logs)?;
    let initrd = logs.join("initramfs.cpio");
    fs::write(&initrd, initramfs(&fs::read(std::env::current_exe()?)?))?;
    let offsets = offsets(vmlinux)?;
    let mut all = true;
    for &scenario in scenarios {
        let Boot { console, qemu } = boot(kernel, &initrd, scenario, &offsets)?;
        let log = logs.join(format!("{}.log", scenario.name()));
        fs::write(&log, &console)?;
        let pass = judge(scenario, &console).map_err(|why| {
            io::Error::other(format!(
                "{} could not run: {why}; console in {}; qemu: {qemu}",
                scenario.name(),
                log.display()
            ))
        })?;
        all &= pass;
        println!(
            "== {} {}",
            scenario.name(),
            if pass { "PASS" } else { "FAIL" }
        );
        for line in console.lines().filter(|l| l.starts_with("RESULT ")) {
            println!("   {line}");
        }
        // the trace of the fault: how often a packet met is_suspend
        let met = console
            .lines()
            .filter(|l| l.contains("Port suspended. Triggering wakeup"))
            .count();
        println!("   a packet met is_suspend: {met} time(s)");
    }
    println!("console logs with the probe trace: {}", logs.display());
    Ok(all)
}

#[cfg(test)]
mod tests {
    use super::*;

    // Console lines captured 2026-12-29 from the unmended surya base (fd78d17954a8),
    // reset-while-suspended.
    const RESET_UNMENDED: &str = "\
RESULT after-reset gadget-to-host=FAIL host-to-gadget=ok
RESULT after-resume-alone gadget-to-host=ok host-to-gadget=ok
TRACE     kworker/u8:0-10      [000] d..1.     3.474277: gether_suspend: (gether_suspend+0x4/0x50) is_suspend=0 txstate=0x0
TRACE             init-1       [001] d..2.     3.872520: ecm_disable: (ecm_disable+0x4/0x90)
TRACE           <idle>-0       [000] d.s3.     6.532456: gether_connect: (gether_connect+0x4/0x2c0) is_suspend=1 txstate=0x0
TRACE             init-1       [001] d..1.     8.776581: gether_resume: (gether_resume+0x4/0x60) is_suspend=1 txstate=0x1
GUEST done
";

    fn arrived() -> String {
        RESET_UNMENDED.replace("=FAIL", "=ok")
    }

    #[test]
    fn a_failed_traffic_fails() {
        assert_eq!(
            judge(Scenario::ResetWhileSuspended, RESET_UNMENDED),
            Ok(false)
        );
        assert_eq!(judge(Scenario::ResetWhileSuspended, &arrived()), Ok(true));
    }

    #[test]
    fn a_result_cut_by_a_kernel_message_fails() {
        // the cut as seen on this console: a kernel line starting inside a guest line
        let cut = arrived().replacen(
            "gadget-to-host=ok",
            "gadget-to-ho[    1.452011] usb 1-1: USB disconnect, device number 2\nst=ok",
            1,
        );
        assert_eq!(judge(Scenario::ResetWhileSuspended, &cut), Ok(false));
    }

    #[test]
    fn a_resume_before_the_connect_is_no_run_of_the_fault() {
        let resumed = arrived().replace(" ecm_disable: ", " gether_resume: ");
        assert!(judge(Scenario::ResetWhileSuspended, &resumed).is_err());
    }

    #[test]
    fn a_guest_that_did_not_end_is_no_run() {
        let unfinished = arrived().replace("GUEST done", "");
        assert!(judge(Scenario::ResetWhileSuspended, &unfinished).is_err());
    }
}
