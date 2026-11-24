SUMMARY = "Static eth interface name"
LICENSE = "CLOSED"

SRC_URI = " \
    file://10-pn_rgmii.link \
"

SRC_URI:append:leopard-dpu-any-ots-ib = " \
    file://10-pn_sgmii1.link \
    file://10-pn_sgmii2.link \
"

do_install() {
    install -d ${D}${systemd_unitdir}/network
    install -m 0644 ${WORKDIR}/10-pn_rgmii.link ${D}${systemd_unitdir}/network
}

do_install:append:leopard-dpu-any-ots-ib() {
    install -m 0644 ${WORKDIR}/10-pn_sgmii1.link ${D}${systemd_unitdir}/network
    install -m 0644 ${WORKDIR}/10-pn_sgmii2.link ${D}${systemd_unitdir}/network
}

FILES:${PN} = " \
    ${systemd_unitdir}/network/10-pn_rgmii.link \
"

FILES:${PN}:append:leopard-dpu-any-ots-ib = " \
    ${systemd_unitdir}/network/10-pn_sgmii1.link \
    ${systemd_unitdir}/network/10-pn_sgmii2.link \
"
