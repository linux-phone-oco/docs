//! The guest's side: pid 1 in the VM. One scenario per boot, told as `RESULT` lines on the
//! console, with the kprobe trace after them.

use std::fs;
use std::io::{self, Write};
use std::path::{Path, PathBuf};
use std::thread::sleep;
use std::time::{Duration, Instant};

use crate::probes::Offsets;
use crate::sys::{self, PacketSocket};
use crate::Scenario;

const GADGET: &str = "/sys/kernel/config/usb_gadget/g";
const TRACING: &str = "/sys/kernel/debug/tracing";
const ROOT_HUB: &str = "/sys/bus/usb/devices/usb1";
const DEVICE: &str = "/sys/bus/usb/devices/1-1";
const PORT_DISABLE: &str = "/sys/bus/usb/devices/1-0:1.0/usb1-port1/disable";
// locally administered, made up for the guest
const GADGET_MAC: [u8; 6] = [0x02, 0, 0, 0, 0, 0x01];
const HOST_MAC: [u8; 6] = [0x02, 0, 0, 0, 0, 0x02];
const ETHERTYPE: u16 = 0x88b5; // IEEE 802 local experimental

type Step = io::Result<()>;

fn say(text: &str) {
    let _ = writeln!(io::stdout(), "GUEST {text}");
}

fn write(path: impl AsRef<Path>, value: &str) -> Step {
    let path = path.as_ref();
    fs::write(path, value)
        .map_err(|e| io::Error::other(format!("write {value:?} to {}: {e}", path.display())))
}

fn read(path: impl AsRef<Path>) -> String {
    fs::read_to_string(path)
        .unwrap_or_default()
        .trim()
        .to_owned()
}

fn wait_for(what: &str, done: impl Fn() -> bool) -> Step {
    let end = Instant::now() + Duration::from_secs(10);
    while !done() {
        if Instant::now() > end {
            return Err(io::Error::other(format!("timed out waiting for {what}")));
        }
        sleep(Duration::from_millis(20));
    }
    Ok(())
}

fn mac_text(mac: [u8; 6]) -> String {
    mac.map(|b| format!("{b:02x}")).join(":")
}

fn netdev(mac: [u8; 6]) -> Option<String> {
    fs::read_dir("/sys/class/net")
        .ok()?
        .flatten()
        .find(|e| read(e.path().join("address")) == mac_text(mac))
        .map(|e| e.file_name().to_string_lossy().into_owned())
}

fn mount_all() -> Step {
    for (fstype, at) in [
        ("proc", "/proc"),
        ("sysfs", "/sys"),
        ("devtmpfs", "/dev"),
        ("configfs", "/sys/kernel/config"),
        ("debugfs", "/sys/kernel/debug"),
    ] {
        sys::mount(fstype, at).or_else(|e| match e.raw_os_error() {
            Some(libc::EBUSY) => Ok(()),
            _ => Err(e),
        })?;
    }
    Ok(())
}

fn watch(offsets: Offsets) -> Step {
    write(
        "/sys/kernel/debug/dynamic_debug/control",
        "module u_ether +p",
    )?;
    write(
        "/sys/kernel/debug/tracing/kprobe_events",
        &(offsets.kprobe_events().join("\n") + "\n"),
    )?;
    write(format!("{TRACING}/events/kprobes/enable"), "1")
}

/// The host leaves interfaces without a driver, as a firmware does that only enumerates.
fn host_binds_no_interface_driver() -> Step {
    write(format!("{ROOT_HUB}/interface_authorized_default"), "0")?;
    write(format!("{ROOT_HUB}/power/control"), "on")
}

fn plug_in_ecm_gadget() -> Step {
    for dir in ["strings/0x409", "configs/c.1", "functions/ecm.usb0"] {
        fs::create_dir_all(format!("{GADGET}/{dir}"))?;
    }
    write(format!("{GADGET}/idVendor"), "0x1d6b")?;
    write(format!("{GADGET}/idProduct"), "0x0104")?;
    write(
        format!("{GADGET}/functions/ecm.usb0/dev_addr"),
        &mac_text(GADGET_MAC),
    )?;
    write(
        format!("{GADGET}/functions/ecm.usb0/host_addr"),
        &mac_text(HOST_MAC),
    )?;
    std::os::unix::fs::symlink(
        format!("{GADGET}/functions/ecm.usb0"),
        format!("{GADGET}/configs/c.1/ecm.usb0"),
    )?;
    write(format!("{GADGET}/UDC"), "dummy_udc.0")?;
    wait_configured()
}

fn wait_configured() -> Step {
    wait_for("the host to configure the gadget", || {
        read(format!("{DEVICE}/bConfigurationValue")) == "1"
    })?;
    sleep(Duration::from_millis(300));
    say("host configured the gadget");
    Ok(())
}

fn suspend_bus() -> Step {
    write(format!("{DEVICE}/power/autosuspend_delay_ms"), "0")?;
    write(format!("{DEVICE}/power/control"), "auto")?;
    wait_for("the device to suspend", || {
        read(format!("{DEVICE}/power/runtime_status")) == "suspended"
    })?;
    sleep(Duration::from_millis(300));
    say("bus suspended");
    Ok(())
}

fn resume_bus() -> Step {
    write(format!("{DEVICE}/power/control"), "on")?;
    sleep(Duration::from_millis(500));
    say("bus resumed by the host");
    Ok(())
}

/// The reset a host's kernel sends when it takes the bus over, while the bus is still suspended.
fn reset_bus_without_resume() -> Step {
    sys::reset_root_port("/dev/bus/usb/001/001")?;
    say("port reset sent to the suspended device");
    sleep(Duration::from_secs(1));
    write(format!("{DEVICE}/power/control"), "on").ok();
    sleep(Duration::from_secs(1));
    enumerate_again()
}

fn enumerate_again() -> Step {
    wait_for("the device to be there", || {
        !read(format!("{DEVICE}/devnum")).is_empty()
    })?;
    let devnum: u32 = read(format!("{DEVICE}/devnum"))
        .parse()
        .map_err(io::Error::other)?;
    if let Err(e) = sys::reset_device(&format!("/dev/bus/usb/001/{devnum:03}")) {
        say(&format!("the host's re-enumeration: {e}"));
    }
    wait_configured()
}

/// The cable out and in again, as the port's power goes off and on.
fn unplug() -> Step {
    write(PORT_DISABLE, "1")?;
    wait_for("the device to go", || !Path::new(DEVICE).exists())?;
    sleep(Duration::from_millis(500));
    say("port powered off");
    Ok(())
}

fn plug_again() -> Step {
    write(PORT_DISABLE, "0")?;
    say("port powered on");
    wait_configured()
}

fn interfaces() -> Vec<PathBuf> {
    let Ok(entries) = fs::read_dir(DEVICE) else {
        return Vec::new();
    };
    entries
        .flatten()
        .filter(|e| e.file_name().to_string_lossy().starts_with("1-1:"))
        .map(|e| e.path())
        .collect()
}

/// The host's cdc_ether binds: it selects altsetting 1 of the data interface.
fn bind_host_driver() -> Step {
    write(format!("{ROOT_HUB}/interface_authorized_default"), "1")?;
    for interface in interfaces() {
        write(interface.join("authorized"), "1")?;
    }
    for interface in interfaces() {
        let name = interface
            .file_name()
            .unwrap_or_default()
            .to_string_lossy()
            .into_owned();
        // refused when the first interface's probe already claimed this one
        let _ = fs::write("/sys/bus/usb/drivers_probe", name);
    }
    wait_for("the host's network interface", || {
        netdev(HOST_MAC).is_some()
    })?;
    sleep(Duration::from_millis(500));
    say("host's cdc_ether bound");
    Ok(())
}

fn links_up() -> io::Result<(String, String)> {
    let gadget = netdev(GADGET_MAC).ok_or_else(|| io::Error::other("no gadget netdev"))?;
    let host = netdev(HOST_MAC).ok_or_else(|| io::Error::other("no host netdev"))?;
    sys::set_up(&gadget, true)?;
    sys::set_up(&host, true)?;
    wait_for("carrier on both ends", || {
        [&gadget, &host]
            .iter()
            .all(|n| read(format!("/sys/class/net/{n}/carrier")) == "1")
    })?;
    Ok((gadget, host))
}

fn arrives(from: &str, to: &str, to_mac: [u8; 6]) -> io::Result<bool> {
    let receiver = PacketSocket::open(to, ETHERTYPE)?;
    let sender = PacketSocket::open(from, ETHERTYPE)?;
    for _ in 0..5 {
        sender.send(to_mac, &[0x5a; 64])?;
        if receiver.receives(200) {
            return Ok(true);
        }
    }
    Ok(false)
}

/// Keeps the result line for the end, when the console is quiet.
fn traffic(when: &str, results: &mut Vec<String>) -> Step {
    let (gadget, host) = links_up()?;
    let to_host = arrives(&gadget, &host, HOST_MAC)?;
    let to_gadget = arrives(&host, &gadget, GADGET_MAC)?;
    let word = |ok| if ok { "ok" } else { "FAIL" };
    results.push(format!(
        "RESULT {when} gadget-to-host={} host-to-gadget={}",
        word(to_host),
        word(to_gadget)
    ));
    Ok(())
}

/// Only the flag and the queue are touched: a resume neither disables an endpoint nor frees a
/// request. usbnet lets the device suspend only while its interface is down.
fn mend_by_resume_alone() -> Step {
    let host = netdev(HOST_MAC).ok_or_else(|| io::Error::other("no host netdev"))?;
    sys::set_up(&host, false)?;
    say("discriminator: a suspend and a resume, nothing else");
    suspend_bus()?;
    resume_bus()
}

/// The bus really is asleep with the link configured, and the gadget has a frame to send: the
/// one time `is_suspend` is right, and the resume that follows must undo it.
fn send_into_real_suspend() -> Step {
    let gadget = netdev(GADGET_MAC).ok_or_else(|| io::Error::other("no gadget netdev"))?;
    let host = netdev(HOST_MAC).ok_or_else(|| io::Error::other("no host netdev"))?;
    sys::set_up(&host, false)?;
    suspend_bus()?;
    PacketSocket::open(&gadget, ETHERTYPE)?.send(HOST_MAC, &[0x5a; 64])?;
    say("the gadget sent a frame into the suspended bus");
    sleep(Duration::from_millis(300));
    resume_bus()
}

fn run(scenario: Scenario, results: &mut Vec<String>) -> Step {
    host_binds_no_interface_driver()?;
    plug_in_ecm_gadget()?;
    match scenario {
        Scenario::ResetWhileSuspended => {
            suspend_bus()?;
            reset_bus_without_resume()?;
            bind_host_driver()?;
            traffic("after-reset", results)?;
            mend_by_resume_alone()?;
            traffic("after-resume-alone", results)
        }
        Scenario::UnplugWhileSuspended => {
            suspend_bus()?;
            unplug()?;
            plug_again()?;
            bind_host_driver()?;
            traffic("after-replug", results)
        }
        Scenario::SuspendResume => {
            suspend_bus()?;
            resume_bus()?;
            bind_host_driver()?;
            traffic("after-resume", results)
        }
        Scenario::SuspendWithTraffic => {
            bind_host_driver()?;
            traffic("before-suspend", results)?;
            send_into_real_suspend()?;
            traffic("after-resume", results)
        }
        Scenario::Replug => {
            bind_host_driver()?;
            traffic("before-replug", results)?;
            unplug()?;
            plug_again()?;
            bind_host_driver()?;
            traffic("after-replug", results)
        }
    }
}

/// No kernel message on the console from here on, so that none cuts a line the runner judges by.
fn quiet_console() {
    if let Err(e) = write("/proc/sys/kernel/printk", "1") {
        say(&format!("ERROR {e}"));
    }
}

pub fn init() -> ! {
    let mut results = Vec::new();
    let outcome = (|| {
        mount_all()?;
        let cmdline = read("/proc/cmdline");
        let value = |key: &str| {
            cmdline
                .split_whitespace()
                .find_map(|w| w.strip_prefix(key))
                .map(str::to_owned)
        };
        let scenario = value("scenario=").and_then(|s| Scenario::from_name(&s));
        let offsets = value("offsets=").and_then(|s| Offsets::from_list(&s));
        let (Some(scenario), Some(offsets)) = (scenario, offsets) else {
            return Err(io::Error::other(
                "the command line lacks scenario= or offsets=",
            ));
        };
        watch(offsets)?;
        run(scenario, &mut results)
    })();
    quiet_console();
    for line in results {
        let _ = writeln!(io::stdout(), "{line}");
    }
    if let Err(e) = outcome {
        say(&format!("ERROR {e}"));
    }
    for line in read(format!("{TRACING}/trace")).lines() {
        if !line.starts_with('#') {
            let _ = writeln!(io::stdout(), "TRACE {line}");
        }
    }
    say("done");
    sys::power_off()
}
