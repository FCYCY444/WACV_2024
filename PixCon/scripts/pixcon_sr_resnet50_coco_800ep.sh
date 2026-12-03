#!/bin/bash
# PixCon-SR pre-training on COCO train2017: ResNet-50, 800 epochs, 4 GPUs
# (batch 4 x 128), mixed precision.
#
# usage: bash scripts/pixcon_sr_resnet50_coco_800ep.sh /path/to/coco [/path/to/unlabeled2017]
#   /path/to/coco      directory that contains train2017/
#   /path/to/unlabeled2017  optional; adds the unlabeled set (COCO+)
# Checkpoints go to work_dirs/selfsup/pixcon_sr_resnet50-coslr-800e_coco.
# An interrupted run resumes from latest.pth when re-run.
set -euo pipefail
[ $# -ge 1 ] || { sed -n 5,7p "$0"; exit 1; }
OPTS=(data.train.main_dir=$(realpath "$1"))
[ $# -ge 2 ] && OPTS+=(data.train.coco_plus_dir=$(realpath "$2"))
cd "$(dirname "$0")/.."

exp="pixcon_sr_resnet50-coslr-800e_coco"
WD=work_dirs/selfsup/${exp}
RESUME=()
[ -f $WD/latest.pth ] && RESUME=(--resume_from $WD/latest.pth)

bash tools/dist_train.sh \
    configs/selfsup/pixcon/${exp}.py \
    4 \
    --work_dir $WD \
    "${RESUME[@]}" \
    --cfg-options "${OPTS[@]}"
