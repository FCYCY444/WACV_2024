#!/bin/bash
# Link the evaluation datasets to where the detectron2 and mmsegmentation
# configs expect them.
#
# usage: bash scripts/link_datasets.sh /path/to/coco /path/to/VOCdevkit [/path/to/cityscapes]
#   /path/to/coco        contains train2017/, val2017/ and annotations/
#   /path/to/VOCdevkit   contains VOC2007/ and VOC2012/ (VOC2012 with the SBD
#                        augmented labels, prepared as in mmsegmentation's instructions)
#   /path/to/cityscapes  optional; contains leftImg8bit/ and gtFine/
set -euo pipefail
[ $# -ge 2 ] || { sed -n 5,9p "$0"; exit 1; }
COCO=$(realpath "$1")
VOC=$(realpath "$2")
CITYSCAPES=$([ $# -ge 3 ] && realpath "$3" || true)
cd "$(dirname "$0")/.."

link() {  # link TARGET NAME; replaces an existing link, never a real directory
    if [ -e "$2" ] && [ ! -L "$2" ]; then echo "$2 exists and is not a link" >&2; exit 1; fi
    ln -sfn "$1" "$2"
    echo "$2 -> $1"
}

# detection (detectron2)
D=tools/benchmarks/detectron2/datasets
mkdir -p $D
link $COCO $D/coco
link $VOC/VOC2007 $D/VOC2007
link $VOC/VOC2012 $D/VOC2012

# segmentation (mmsegmentation)
mkdir -p data
link $VOC data/VOCdevkit
[ -z "$CITYSCAPES" ] || link $CITYSCAPES data/cityscapes
