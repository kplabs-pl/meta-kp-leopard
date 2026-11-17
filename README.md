# meta-kp-leopard

This layer provides boot firmware and linux image for KP Labs' Leopard DPU and Leopard EBB.


## Available machines

- ``leopard-dpu`` - Leopard DPU (deprecated)
- ``leopard-dpu-zu9eg`` - Leopard DPU, ZynqMP ZU9EG variant
- ``leopard-dpu-zu15eg`` - Leopard DPU, ZynqMP ZU15EG variant
- ``leopard-dpu-zu9eg-ots-ib`` - Leopard DPU with Off-The-Shelf Interface Board, ZynqMP ZU9EG variant
- ``leopard-dpu-zu15eg-ots-ib`` - Leopard DPU with Off-The-Shelf Interface Board, ZynqMP ZU15EG variant
- ``leopard-ebb`` - Leopard EBB

### Leopard DPU with Off-The-Shelf Interface Board

Images built for ``leopard-dpu-*-ots-ib`` machines install ``ots-ib-bitstream``. By default it is provided by
``reference-ots-ib-bitstream``, which builds bitstream and device tree overlay from the machine's hardware design
(``virtual/hdf``, e.g. ``external-hdf`` with ``HDF_URI`` pointing to the reference OTS-IB .xsa). To use a custom
implementation, provide ``ots-ib-bitstream`` from another recipe and set ``PREFERRED_PROVIDER_ots-ib-bitstream``.


## Available Targets

- ``leopard-all`` - builds all required boot firmware and software to run on Leopard EBB/DPU (depends on provided machine)
- ``zynqmp-dram-test`` - builds ZynqMP DRAM Test executable used for validating DDR timings; refer to [README](./recipes-applications/zynqmp-dram-test/README.md) for more information on running it.


## Dependencies

This layer depends on:

```
URI: https://github.com/kplabs-pl/meta-kp-classes.git
layers: *
```

```
URI: https://git.yoctoproject.org/poky
layers: meta, meta-poky, meta-yocto-bsp
```

```
URI: https://git.openembedded.org/meta-openembedded/
layers: meta-oe, meta-networking
```

```
URI: https://git.yoctoproject.org/meta-mingw/
layers: *
```

```
URI: https://github.com/Xilinx/meta-xilinx.git
layers: meta-xilinx-bsp, meta-xilinx-core, meta-xlinx-standalone
```

```
URI: https://github.com/Xilinx/meta-xilinx-tools.git
layers: *
```