//! Does a gadget's network come back after the bus is reset while suspended? Run on a build host
//! with a kernel made from `kernel.config`; no phone and no module on the host. As pid 1 the same
//! program is the guest's whole userspace.

mod guest;
mod probes;
mod runner;
mod sys;

use std::path::PathBuf;
use std::process::ExitCode;

use argenv_resolve::*;

#[derive(Clone, Copy)]
pub enum Scenario {
    /// The fault: configured at altsetting 0, bus suspend, bus reset, altsetting 1, traffic.
    ResetWhileSuspended,
    /// The same through a disconnect while suspended in place of the reset.
    UnplugWhileSuspended,
    /// Control: suspend and resume.
    SuspendResume,
    /// Control: a real suspend that the gadget has traffic for, then resume.
    SuspendWithTraffic,
    /// Control: a plain re-plug with the link in use.
    Replug,
}

impl Scenario {
    const ALL: [Self; 5] = [
        Self::ResetWhileSuspended,
        Self::UnplugWhileSuspended,
        Self::SuspendResume,
        Self::SuspendWithTraffic,
        Self::Replug,
    ];

    fn name(self) -> &'static str {
        match self {
            Self::ResetWhileSuspended => "reset-while-suspended",
            Self::UnplugWhileSuspended => "unplug-while-suspended",
            Self::SuspendResume => "suspend-resume",
            Self::SuspendWithTraffic => "suspend-with-traffic",
            Self::Replug => "replug",
        }
    }

    fn from_name(name: &str) -> Option<Self> {
        Self::ALL.into_iter().find(|s| s.name() == name)
    }

    /// The traffic the guest tries, by the label of its `RESULT` line; each must arrive both ways.
    fn results(self) -> &'static [&'static str] {
        match self {
            Self::ResetWhileSuspended => &["after-reset", "after-resume-alone"],
            Self::UnplugWhileSuspended => &["after-replug"],
            Self::SuspendResume => &["after-resume"],
            Self::SuspendWithTraffic => &["before-suspend", "after-resume"],
            Self::Replug => &["before-replug", "after-replug"],
        }
    }

    /// Whether the run means something only if the gadget was suspended and then connected with
    /// no resume between.
    fn sets_up_the_fault(self) -> bool {
        matches!(self, Self::ResetWhileSuspended | Self::UnplugWhileSuspended)
    }
}

contract! {
    KERNEL: String = Input {
        key: "kernel",
        ty: Type::String,
        arg: Some(Arg { value_name: "BZIMAGE", ..Arg::long("kernel") }),
        summary: "The kernel under test, built from kernel.config over tinyconfig.",
        ..Input::EMPTY
    };
    VMLINUX: String = Input {
        key: "vmlinux",
        ty: Type::String,
        arg: Some(Arg { value_name: "VMLINUX", ..Arg::long("vmlinux") }),
        summary: "The same build's vmlinux, whose debug information pahole reads.",
        ..Input::EMPTY
    };
    LOGS: String = Input {
        key: "logs",
        ty: Type::String,
        arg: Some(Arg { value_name: "DIR", ..Arg::long("logs") }),
        summary: "Where the initramfs and each scenario's console log go.",
        ..Input::EMPTY
    };
}

fn main() -> ExitCode {
    if std::process::id() == 1 {
        guest::init();
    }
    let resolved = Contract::parse_and_lint(OnProblems::FailOnError);
    let (Some(kernel), Some(vmlinux), Some(logs)) = (
        Contract::KERNEL.get_from(&resolved),
        Contract::VMLINUX.get_from(&resolved),
        Contract::LOGS.get_from(&resolved),
    ) else {
        eprintln!("give --kernel, --vmlinux and --logs");
        return ExitCode::from(2);
    };
    match runner::run(
        &PathBuf::from(kernel),
        &PathBuf::from(vmlinux),
        &PathBuf::from(logs),
        &Scenario::ALL,
    ) {
        Ok(true) => ExitCode::SUCCESS,
        Ok(false) => ExitCode::from(1),
        Err(e) => {
            eprintln!("{e}");
            ExitCode::from(2)
        }
    }
}
