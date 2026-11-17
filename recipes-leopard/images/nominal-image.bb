LICENSE = "CLOSED"

inherit base-leopard-image

IMAGE_INSTALL:append:leopard-dpu-any = " \
    leopard-communication-hub \
"

IMAGE_INSTALL:append:leopard-ebb = " \
    init-fan \
    libusb1 \
"

IMAGE_INSTALL:append:leopard-dpu-any-ots-ib = " \
    reference-ots-ib-bitstream \
    leopard-dpu-ots-ib-peripherals-rules \
    libgpiod-tools \
    spitools \
    spidev-test \
    can-utils \
    fpga-manager-script \
    iperf3 \
    mdio-tools \
    nano \
    fio \
    devmem2 \
"
