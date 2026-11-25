SUMMARY = "Leopard peripherals rules"
LICENSE = "CLOSED"
DESCRIPTION = "UDEV rules for creating well-named symlinks of OTS-IB devices in Linux runtime"

inherit udev-rules

COMPATIBLE_MACHINE = "^(leopard-dpu-any-ots-ib)$"

SRC_URI = " \
    file://02-rs422.rules \
"

FILES:${PN} = " \
    ${sysconfdir}/udev/rules.d/02-rs422.rules \
"
