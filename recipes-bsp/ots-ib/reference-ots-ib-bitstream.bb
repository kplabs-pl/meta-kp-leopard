SUMMARY = "Leopard DPU Off-The-Shelf Interface Board bitstream autoloading & complementary .dtsi addons"
LICENSE = "CLOSED"

inherit bitstream systemd

COMPATIBLE_MACHINE = "^(leopard-dpu-any-ots-ib)$"

PROVIDES += "ots-ib-bitstream"
RPROVIDES:${PN} += "ots-ib-bitstream"

LEOPARD_DEFAULT_XSA_BASE_NAME:leopard-dpu-zu9eg-ots-ib = "leopard_ots_ib_base_zu9"
LEOPARD_DEFAULT_XSA_BASE_NAME:leopard-dpu-zu15eg-ots-ib = "leopard_ots_ib_base_zu15"

BITSTREAM_NAME ?= "${LEOPARD_DEFAULT_XSA_NAME_BASE}"
BITSTREAM_HDF_FILE ?= "${DEPLOY_DIR_IMAGE}/${MACHINE}.xsa"

FILESEXTRAPATHS:prepend := "${THISDIR}/overlays:"
FILESEXTRAPATHS:prepend := "${THISDIR}/systemd:"

SRC_URI:append = " \
    file://autoload-ots-ib-bitstream.service \
    file://gpio.dtsi \
    file://spw.dtsi \
    file://sgmii.dtsi \
    file://spi.dtsi \
"

DTSI_ADDONS = " \
    ${WORKDIR}/gpio.dtsi \
    ${WORKDIR}/spw.dtsi \
    ${WORKDIR}/sgmii.dtsi \
    ${WORKDIR}/spi.dtsi \
"

SYSTEMD_AUTO_ENABLE = "enable"
SYSTEMD_SERVICE:${PN} = " \
    autoload-ots-ib-bitstream.service \
"

FILES:${PN} += " \
    ${systemd_system_unitdir}/autoload-ots-ib-bitstream.service \
"

do_install:append() {
    install -d ${D}${systemd_system_unitdir}

    install -m 0644 ${WORKDIR}/autoload-ots-ib-bitstream.service ${D}${systemd_system_unitdir}
}

do_unpack[depends] += "virtual/hdf:do_deploy"
