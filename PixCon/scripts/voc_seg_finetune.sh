#!/bin/bash
# Fine-tune a pre-trained backbone on PASCAL VOC12-aug segmentation: FCN,
# 513x513 crops, 30k iterations, 4 GPUs, total batch 16; evaluated on VOC12 val.
#
# usage: bash scripts/voc_seg_finetune.sh [EXP_NAME]
#   EXP_NAME  work_dirs/selfsup/EXP_NAME/backbone.pth is fine-tuned
#             (default pixcon_sr_resnet50-coslr-800e_coco)
set -euo pipefail
cd "$(dirname "$0")/.."

EXP_NAME=${1:-pixcon_sr_resnet50-coslr-800e_coco}

bash tools/benchmarks/mmsegmentation/mim_dist_train.sh \
    configs/benchmarks/mmsegmentation/voc12aug/fcn_d6_r50-d16_513x513_30k_voc12aug_moco.py \
    work_dirs/selfsup/${EXP_NAME}/backbone.pth \
    4 \
    --work-dir work_dirs/selfsup/benchmarks/mmseg/voc12aug/${EXP_NAME}
