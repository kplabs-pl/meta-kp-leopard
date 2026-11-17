# meta-kp-leopard

This layer provides boot firmware and linux image for KP Labs' Leopard DPU and Leopard EBB.


## Available machines

- ``leopard-dpu`` - Leopard DPU (deprecated), falls back to `leopard-dpu-zu9eg`; Will be removed in future releases
- ``leopard-dpu-zu9eg`` - Leopard DPU, ZynqMP ZU9EG variant
- ``leopard-dpu-zu15eg`` - Leopard DPU, ZynqMP ZU15EG variant
- ``leopard-dpu-zu9eg-ots-ib`` - Leopard DPU with Off-The-Shelf Interface Board, ZynqMP ZU9EG variant
- ``leopard-dpu-zu15eg-ots-ib`` - Leopard DPU with Off-The-Shelf Interface Board, ZynqMP ZU15EG variant
- ``leopard-ebb`` - Leopard EBB

### Leopard DPU with Off-The-Shelf Interface Board

Images built for ``leopard-dpu-<zu9eg|zu15eg>-ots-ib`` require ``ots-ib-bitstream`` provider. KP Labs provide default ``reference-ots-ib-bitstream`` within this layer. It depends on Vivado design which has to be provided by user. Documentation on how to create such Vivado design is available on docs.kplabs.space

User can provide their own ``ots-ib-bitstream``, just set `PREFERRED_PROVIDER_ots-ib-bitstream = "your_recipe"` in your machine definition file.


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