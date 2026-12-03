#!/bin/bash
# Fine-tune a pre-trained backbone on Cityscapes segmentation: FCN, 769x769
# crops, 90k iterations, 4 GPUs, total batch 16; evaluated on the val set.
#
# usage: bash scripts/cityscapes_finetune.sh [EXP_NAME]
#   EXP_NAME  work_dirs/selfsup/EXP_NAME/backbone.pth is fine-tuned
#             (default pixcon_sr_resnet50-coslr-800e_coco)
set -euo pipefail
cd "$(dirname "$0")/.."

EXP_NAME=${1:-pixcon_sr_resnet50-coslr-800e_coco}

bash tools/benchmarks/mmsegmentation/mim_dist_train.sh \
    configs/benchmarks/mmsegmentation/cityscapes/fcn_d6_r50-d16_769x769_90k_cityscapes_moco.py \
    work_dirs/selfsup/${EXP_NAME}/backbone.pth \
    4 \
    --work-dir work_dirs/selfsup/benchmarks/mmseg/cityscapes/${EXP_NAME}
