#!/bin/bash
# Fine-tune a pre-trained backbone on COCO: Mask R-CNN R50-FPN, 1x schedule
# (90k iterations), 4 GPUs, total batch 16.
# Mixed precision is on by default; AMP=False gives fp32, detectron2's default.
# 800-epoch PixCon-SR checkpoint: box AP 40.73 / 40.52 with mixed precision
# (SEED=1 / SEED=2) and 40.29 in fp32; the paper reports 40.8.
#
# usage: [AMP=True] [SEED=-1] bash scripts/coco_finetune.sh [EXP_NAME]
#   EXP_NAME  work_dirs/selfsup/EXP_NAME/detection.pkl is fine-tuned
#             (default pixcon_sr_resnet50-coslr-800e_coco)
#   SEED      -1 picks a random seed, as detectron2 does by default
# An interrupted run resumes from its last checkpoint when re-run.
set -euo pipefail
cd "$(dirname "$0")/.."

EXP_NAME=${1:-pixcon_sr_resnet50-coslr-800e_coco}
AMP=${AMP:-True}
SEED=${SEED:--1}
OUT=work_dirs/selfsup/benchmarks/detectron2/coco/${EXP_NAME}
[ "$AMP" = True ] || OUT=${OUT}_fp32
export DETECTRON2_DATASETS=${DETECTRON2_DATASETS:-$PWD/tools/benchmarks/detectron2/datasets}

python tools/benchmarks/detectron2/train_net.py \
    --config-file configs/benchmarks/detectron2/coco_R_50_FPN_1x_moco.yaml \
    --num-gpus 4 --resume \
    MODEL.WEIGHTS work_dirs/selfsup/${EXP_NAME}/detection.pkl \
    OUTPUT_DIR $OUT \
    SOLVER.AMP.ENABLED $AMP \
    SEED $SEED
