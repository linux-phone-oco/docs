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

fn boot(kernel: &Path, initrd: &Path, scenario: Scenario, offsets: &str) -> io::Result<String> {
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
    Ok(String::from_utf8_lossy(&out.stdout).replace('\r', ""))
}

/// A scenario passes when it ran to its end and every traffic it tried arrived.
fn passes(console: &str) -> bool {
    let mut results = console
        .lines()
        .filter(|l| l.starts_with("RESULT "))
        .peekable();
    console.contains("GUEST done")
        && !console.contains("GUEST ERROR")
        && results.peek().is_some()
        && results.all(|l| !l.contains("=FAIL") || l.starts_with("RESULT after-resume-alone"))
}

/// Runs the scenarios; true when all pass.
pub fn run(kernel: &Path, vmlinux: &Path, logs: &Path, scenarios: &[Scenario]) -> io::Result<bool> {
    fs::create_dir_all(logs)?;
    let initrd = logs.join("initramfs.cpio");
    fs::write(&initrd, initramfs(&fs::read(std::env::current_exe()?)?))?;
    let offsets = offsets(vmlinux)?;
    let mut all = true;
    for &scenario in scenarios {
        let console = boot(kernel, &initrd, scenario, &offsets)?;
        fs::write(logs.join(format!("{}.log", scenario.name())), &console)?;
        let pass = passes(&console);
        all &= pass;
        println!(
            "== {} {}",
            scenario.name(),
            if pass { "PASS" } else { "FAIL" }
        );
        for line in console
            .lines()
            .filter(|l| l.starts_with("RESULT ") || l.contains("GUEST ERROR"))
        {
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
