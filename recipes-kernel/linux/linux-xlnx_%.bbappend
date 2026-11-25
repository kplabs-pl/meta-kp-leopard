FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

KMACHINE:leopard-ebb ?= 'leopard-ebb'
KMACHINE:leopard-dpu-any ?= 'leopard-dpu'

SRC_URI:append = " \
    file://disable_unused_kernel_features.cfg \
    file://sata.cfg \
    file://spi-slave.cfg \
    file://gpio-aggregator.cfg \
    file://0001-add-kplabs-gpio-aggregator.patch \
"

SRC_URI:append:leopard-ebb = " \
    file://fan-controller-support.cfg \
"

SRC_URI:append:leopard-dpu-any-ots-ib = " \
    file://spi-dev.cfg \
    file://can.cfg \
"

KERNEL_IMAGETYPES += "Image.lzma"
