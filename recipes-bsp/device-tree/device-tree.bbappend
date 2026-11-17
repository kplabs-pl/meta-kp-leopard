FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI = " \
    file://si5338.dtsi \
    file://sata.dtsi \
    file://nand-controller.dtsi \
    file://boot-flash-partitions.dtsi \
"

SRC_URI:append:leopard-dpu-any = " \
    file://dpu-boot-flash-controller.dtsi \
    file://dpu-sata-control.dtsi \
    file://dpu-ethernet.dtsi \
    file://leopard-pn-id.dtsi \
    file://remove-spi0.dtsi \
"

SRC_URI:append:leopard-ebb = " \
    file://fan-controller.dtsi \
    file://ebb-boot-flash-controller.dtsi \
    file://ebb-sata-control.dtsi \
"

EXTRA_DT_INCLUDE_FILES:append = " \
    si5338.dtsi \
    sata.dtsi \
    nand-controller.dtsi \
    boot-flash-partitions.dtsi \
"

EXTRA_DT_INCLUDE_FILES:append:leopard-dpu-any = " \
    dpu-boot-flash-controller.dtsi \
    dpu-sata-control.dtsi \
    dpu-ethernet.dtsi \
    leopard-pn-id.dtsi \
    remove-spi0.dtsi \
"

EXTRA_DT_INCLUDE_FILES:append:leopard-ebb = " \
    fan-controller.dtsi \
    ebb-boot-flash-controller.dtsi \
    ebb-sata-control.dtsi \
"

EXTRA_DT_FILES:append:leopard-dpu-any = " \
    overlay/leopard-spi-slave-overlay.dtsi \
"

YAML_ENABLE_DT_OVERLAY = "1"

# Leopard DPU with Off-The-Shelf Interface Board; must come after dpu-ethernet.dtsi
SRC_URI:append:leopard-dpu-any-ots-ib = " \
    file://ots-ib-ethernet.dtsi \
"

EXTRA_DT_INCLUDE_FILES:append:leopard-dpu-any-ots-ib = " \
    ots-ib-ethernet.dtsi \
"
