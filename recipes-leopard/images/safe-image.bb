SUMMARY = "Leopard Safe image"
LICENSE = "CLOSED"

inherit base-leopard-image

IMAGE_FSTYPES:append = " cpio.lzma"

IMAGE_INSTALL:append:leopard-dpu-any = " \
    leopard-communication-hub \
"

IMAGE_INSTALL:append:leopard-dpu-any-ots-ib = " \
    reference-ots-ib-bitstream \
    leopard-dpu-ots-ib-peripherals-rules \
    can-utils \
"
