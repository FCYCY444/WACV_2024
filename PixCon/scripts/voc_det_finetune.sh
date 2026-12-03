#!/bin/bash
# Fine-tune a pre-trained backbone on PASCAL VOC07+12 detection: Faster R-CNN
# R50-C4, 24k iterations, 4 GPUs; evaluated on VOC07 test.
#
# usage: bash scripts/voc_det_finetune.sh [EXP_NAME]
#   EXP_NAME  work_dirs/selfsup/EXP_NAME/detection.pkl is fine-tuned
#             (default pixcon_sr_resnet50-coslr-800e_coco)
# An interrupted run resumes from its last checkpoint when re-run.
set -euo pipefail
cd "$(dirname "$0")/.."

EXP_NAME=${1:-pixcon_sr_resnet50-coslr-800e_coco}
export DETECTRON2_DATASETS=${DETECTRON2_DATASETS:-$PWD/tools/benchmarks/detectron2/datasets}

bash tools/benchmarks/detectron2/run.sh \
    configs/benchmarks/detectron2/pascal_voc_R_50_C4_24k_moco.yaml \
    work_dirs/selfsup/${EXP_NAME}/detection.pkl \
    work_dirs/selfsup/benchmarks/detectron2/voc12/${EXP_NAME}
