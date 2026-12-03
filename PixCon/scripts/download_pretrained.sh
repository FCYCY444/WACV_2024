#!/bin/bash
# Download the reproduced 800-epoch PixCon-SR ResNet-50 backbone from
# https://huggingface.co/pangzs/pixcon-sr-resnet50-coco-800e to
# work_dirs/selfsup/pixcon_sr_resnet50-coslr-800e_coco/backbone.pth, where the
# evaluation scripts expect it.
#
# usage: bash scripts/download_pretrained.sh
set -euo pipefail
cd "$(dirname "$0")/.."

WD=work_dirs/selfsup/pixcon_sr_resnet50-coslr-800e_coco
mkdir -p $WD
curl -L --fail -o $WD/backbone.pth \
    https://huggingface.co/pangzs/pixcon-sr-resnet50-coco-800e/resolve/main/backbone.pth
echo "f08f57ba0e844bfd80f49f0b5035a432ed95edab2652fbfb9ab98b688f029136  $WD/backbone.pth" | sha256sum -c
