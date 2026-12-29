//! The few system calls std does not offer, each a small safe function.

use std::ffi::CString;
use std::fs::OpenOptions;
use std::io;
use std::os::fd::{AsRawFd, FromRawFd, OwnedFd};

fn check(ret: libc::c_int) -> io::Result<libc::c_int> {
    if ret < 0 {
        Err(io::Error::last_os_error())
    } else {
        Ok(ret)
    }
}

pub fn mount(fstype: &str, target: &str) -> io::Result<()> {
    std::fs::create_dir_all(target)?;
    let fstype = CString::new(fstype)?;
    let target = CString::new(target)?;
    // SAFETY: both strings are NUL-terminated and live across the call.
    let ret = unsafe {
        libc::mount(
            fstype.as_ptr(),
            target.as_ptr(),
            fstype.as_ptr(),
            0,
            std::ptr::null(),
        )
    };
    check(ret).map(drop)
}

pub fn power_off() -> ! {
    // SAFETY: no arguments to get wrong; the guest has nothing to lose.
    unsafe {
        libc::sync();
        libc::reboot(libc::RB_POWER_OFF);
    }
    loop {
        std::thread::sleep(std::time::Duration::from_secs(1));
    }
}

#[repr(C)]
struct CtrlTransfer {
    request_type: u8,
    request: u8,
    value: u16,
    index: u16,
    length: u16,
    timeout_ms: u32,
    data: *mut libc::c_void,
}

const USBDEVFS_CONTROL: libc::c_ulong = 0xc018_5500;
const USBDEVFS_RESET: libc::c_ulong = 0x5514;

/// A bus reset of the root hub's port 1 as the hub sends it: unlike `USBDEVFS_RESET` on the
/// device, it does not resume the suspended device first.
pub fn reset_root_port(root_hub_node: &str) -> io::Result<()> {
    let file = OpenOptions::new()
        .read(true)
        .write(true)
        .open(root_hub_node)?;
    // SetPortFeature(PORT_RESET) on port 1 (USB 2.0 spec, chapter 11, hub class requests)
    let mut transfer = CtrlTransfer {
        request_type: 0x23,
        request: 3,
        value: 4,
        index: 1,
        length: 0,
        timeout_ms: 1000,
        data: std::ptr::null_mut(),
    };
    // SAFETY: the struct matches usbdevfs_ctrltransfer and asks for no data.
    check(unsafe { libc::ioctl(file.as_raw_fd(), USBDEVFS_CONTROL as _, &mut transfer) }).map(drop)
}

pub fn reset_device(node: &str) -> io::Result<()> {
    let file = OpenOptions::new().write(true).open(node)?;
    // SAFETY: USBDEVFS_RESET takes no argument.
    check(unsafe { libc::ioctl(file.as_raw_fd(), USBDEVFS_RESET as _, 0) }).map(drop)
}

/// A packet socket on one interface, for one ethertype.
pub struct PacketSocket {
    fd: OwnedFd,
    ifindex: i32,
    ethertype: u16,
}

fn ifreq(name: &str) -> libc::ifreq {
    // SAFETY: ifreq is plain data; all zeroes is a valid value.
    let mut req: libc::ifreq = unsafe { std::mem::zeroed() };
    for (dst, src) in req
        .ifr_name
        .iter_mut()
        .zip(name.bytes().take(libc::IFNAMSIZ - 1))
    {
        *dst = src as libc::c_char;
    }
    req
}

pub fn set_up(name: &str, up: bool) -> io::Result<()> {
    // SAFETY: a plain socket call; the result is checked and owned.
    let fd = check(unsafe { libc::socket(libc::AF_PACKET, libc::SOCK_RAW, 0) })?;
    // SAFETY: fd is a fresh descriptor nobody else owns.
    let fd = unsafe { OwnedFd::from_raw_fd(fd) };
    let mut req = ifreq(name);
    // SAFETY: req is a valid ifreq and SIOCGIFFLAGS fills ifru_flags.
    unsafe {
        check(libc::ioctl(
            fd.as_raw_fd(),
            libc::SIOCGIFFLAGS as _,
            &mut req,
        ))?;
        if up {
            req.ifr_ifru.ifru_flags |= libc::IFF_UP as libc::c_short;
        } else {
            req.ifr_ifru.ifru_flags &= !(libc::IFF_UP as libc::c_short);
        }
        check(libc::ioctl(
            fd.as_raw_fd(),
            libc::SIOCSIFFLAGS as _,
            &mut req,
        ))?;
    }
    Ok(())
}

impl PacketSocket {
    pub fn open(name: &str, ethertype: u16) -> io::Result<Self> {
        let protocol = ethertype.to_be();
        // SAFETY: a plain socket call; the result is checked and owned.
        let fd =
            check(unsafe { libc::socket(libc::AF_PACKET, libc::SOCK_DGRAM, i32::from(protocol)) })?;
        // SAFETY: fd is a fresh descriptor nobody else owns.
        let fd = unsafe { OwnedFd::from_raw_fd(fd) };
        let cname = CString::new(name)?;
        // SAFETY: cname is NUL-terminated.
        let ifindex = unsafe { libc::if_nametoindex(cname.as_ptr()) } as i32;
        let socket = Self {
            fd,
            ifindex,
            ethertype,
        };
        let addr = socket.address([0; 6]);
        // SAFETY: addr is a sockaddr_ll of the size given.
        check(unsafe {
            libc::bind(
                socket.fd.as_raw_fd(),
                (&raw const addr).cast(),
                size_of_val(&addr) as u32,
            )
        })?;
        Ok(socket)
    }

    fn address(&self, mac: [u8; 6]) -> libc::sockaddr_ll {
        // SAFETY: sockaddr_ll is plain data; all zeroes is a valid value.
        let mut addr: libc::sockaddr_ll = unsafe { std::mem::zeroed() };
        addr.sll_family = libc::AF_PACKET as u16;
        addr.sll_protocol = self.ethertype.to_be();
        addr.sll_ifindex = self.ifindex;
        addr.sll_halen = 6;
        addr.sll_addr[..6].copy_from_slice(&mac);
        addr
    }

    pub fn send(&self, to: [u8; 6], payload: &[u8]) -> io::Result<()> {
        let addr = self.address(to);
        // SAFETY: payload and addr are valid for the lengths given.
        let sent = unsafe {
            libc::sendto(
                self.fd.as_raw_fd(),
                payload.as_ptr().cast(),
                payload.len(),
                libc::MSG_DONTWAIT,
                (&raw const addr).cast(),
                size_of_val(&addr) as u32,
            )
        };
        check(sent as libc::c_int).map(drop)
    }

    /// Whether a frame of this socket's type arrives within `timeout_ms`.
    pub fn receives(&self, timeout_ms: i32) -> bool {
        let mut poll = libc::pollfd {
            fd: self.fd.as_raw_fd(),
            events: libc::POLLIN,
            revents: 0,
        };
        let mut buf = [0u8; 2048];
        // SAFETY: one pollfd and a buffer of the length given.
        unsafe {
            libc::poll(&mut poll, 1, timeout_ms) > 0
                && libc::recv(self.fd.as_raw_fd(), buf.as_mut_ptr().cast(), buf.len(), 0) > 0
        }
    }
}
