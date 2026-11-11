# Backwards compatibility for machines defined outside this layer that set
# the deprecated "leopard-dpu" machine override (e.g. MACHINEOVERRIDES =. "leopard-dpu:").
# Recipes in this layer use "leopard-dpu-any", so add it to such machines.
# TODO: Remove together with the deprecated "leopard-dpu" machine override,
# see https://kplabs.atlassian.net/browse/LPS-1157
addhandler leopard_dpu_any_compat
python leopard_dpu_any_compat() {
    overrides = (e.data.getVar('MACHINEOVERRIDES') or '').split(':')
    if 'leopard-dpu' in overrides and 'leopard-dpu-any' not in overrides:
        e.data.prependVar('MACHINEOVERRIDES', 'leopard-dpu-any:')
}
leopard_dpu_any_compat[eventmask] = "bb.event.ConfigParsed"
