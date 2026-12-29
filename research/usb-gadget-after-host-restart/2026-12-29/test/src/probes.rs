//! What the guest watches in the kernel: kprobe events on u_ether's entry points, each with the
//! flag and the queue's state read at that moment. The field offsets come from the runner, which
//! reads them from the built kernel's debug information.

/// Offsets in the kernel under test, passed on its command line as `offsets=a,b,c,d,e`.
#[derive(Clone, Copy)]
pub struct Offsets {
    pub gether_is_suspend: u64,
    pub gether_ioport: u64,
    pub eth_dev_net: u64,
    pub net_device_tx: u64,
    pub netdev_queue_state: u64,
}

impl Offsets {
    pub const FIELDS: [(&'static str, &'static str); 5] = [
        ("gether", "is_suspend"),
        ("gether", "ioport"),
        ("eth_dev", "net"),
        ("net_device", "_tx"),
        ("netdev_queue", "state"),
    ];

    pub fn from_list(list: &str) -> Option<Self> {
        let v: Vec<u64> = list
            .split(',')
            .map(|n| n.parse().ok())
            .collect::<Option<_>>()?;
        let [gether_is_suspend, gether_ioport, eth_dev_net, net_device_tx, netdev_queue_state] =
            v[..]
        else {
            return None;
        };
        Some(Self {
            gether_is_suspend,
            gether_ioport,
            eth_dev_net,
            net_device_tx,
            netdev_queue_state,
        })
    }

    /// The lines for tracefs `kprobe_events`. `txstate` bit 0 is `__QUEUE_STATE_DRV_XOFF`:
    /// the queue the driver stopped.
    pub fn kprobe_events(self) -> Vec<String> {
        let flag = format!("is_suspend=+{}($arg1):u8", self.gether_is_suspend);
        let state = format!(
            "txstate=+{}(+{}(+{}(+{}($arg1)))):x64",
            self.netdev_queue_state, self.net_device_tx, self.eth_dev_net, self.gether_ioport
        );
        [
            "gether_connect",
            "gether_suspend",
            "gether_resume",
            "gether_disconnect",
        ]
        .iter()
        .map(|f| format!("p:{f} {f} {flag} {state}"))
        .chain([
            "p:ecm_disable ecm_disable".to_owned(),
            "r:eth_start_xmit eth_start_xmit ret=$retval:x32".to_owned(),
        ])
        .collect()
    }
}
