inherit kp-gitlab-asset

GITLAB_ASSET_PROJECT_NUMBER:leopard-dpu-zu9eg-ots-ib = "1404"
GITLAB_ASSET_TAG:leopard-dpu-zu9eg-ots-ib = "1.1.1"
GITLAB_ASSET_NAME:leopard-dpu-zu9eg-ots-ib = "leopard_ots_ib_base_zu9.xsa"
ASSET_SHA256:leopard-dpu-zu9eg-ots-ib = "531f90424c1bac6386784a84754fd59947bbef7f4636811264ac5a7b74077554"

GITLAB_ASSET_PROJECT_NUMBER:leopard-dpu-zu15eg-ots-ib = "1404"
GITLAB_ASSET_TAG:leopard-dpu-zu15eg-ots-ib = "1.1.1"
GITLAB_ASSET_NAME:leopard-dpu-zu15eg-ots-ib = "leopard_ots_ib_base_zu15.xsa"
ASSET_SHA256:leopard-dpu-zu15eg-ots-ib = "ed0c771bab5506ca2c86614f158bd336df32822b31f8b6da47d96cabcf4ba723"

SRC_URI[sha256sum] = "${ASSET_SHA256}"

SRC_URI:append = " \
    ${GITLAB_ASSET_URL} \
"