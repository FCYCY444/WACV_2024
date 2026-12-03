#!/bin/bash
# Extract the backbone from a pre-training checkpoint (backbone.pth, used for
# segmentation) and convert it to detectron2 format (detection.pkl).
#
# usage: bash scripts/extract_backbone.sh [EXP_NAME] [EPOCH]
#   EXP_NAME  default pixcon_sr_resnet50-coslr-800e_coco
#   EPOCH     default 800; reads work_dirs/selfsup/EXP_NAME/epoch_EPOCH.pth,
#             or, if that is missing, only converts an existing backbone.pth
set -euo pipefail
cd "$(dirname "$0")/.."

EXP_NAME=${1:-pixcon_sr_resnet50-coslr-800e_coco}
EPOCH=${2:-800}
WD=work_dirs/selfsup/${EXP_NAME}

if [ -f $WD/epoch_${EPOCH}.pth ]; then
    python tools/extract_backbone_weights.py \
        $WD/epoch_${EPOCH}.pth \
        $WD/backbone.pth
else  # e.g. a downloaded backbone.pth: only convert it
    echo "$WD/epoch_${EPOCH}.pth not found, converting $WD/backbone.pth"
fi
python tools/benchmarks/detectron2/convert-pretrain-to-detectron2.py \
    $WD/backbone.pth \
    $WD/detection.pkl
