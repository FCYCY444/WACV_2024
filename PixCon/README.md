## Installation
```shell
cd PixCon
conda env create -f environment.yml
conda activate pixcon
```

All scripts below use 4 GPUs and document their arguments in their header.
An interrupted pre-training or detection run resumes from its last checkpoint
when the script is re-run.

## Pre-training on COCO

**Step 0.** Download [COCO dataset](http://images.cocodataset.org/zips/train2017.zip). You can also download the [unlabeled set](http://images.cocodataset.org/zips/unlabeled2017.zip), which combined with the previous downloaded set becomes COCO+.

**Step 1.** Run the pre-training script with the COCO directory (the one that contains `train2017/`). Add the unlabeled set as a second argument to pre-train on COCO+.
```shell
bash scripts/pixcon_sr_resnet50_coco_800ep.sh /data/path/to/coco
# COCO+:
bash scripts/pixcon_sr_resnet50_coco_800ep.sh /data/path/to/coco /data/path/to/unlabeled2017
```
Checkpoints are saved to `work_dirs/selfsup/pixcon_sr_resnet50-coslr-800e_coco`.

## Pre-trained Model

The ResNet-50 backbone pre-trained for 800 epochs with this code is available on [Hugging Face](https://huggingface.co/pangzs/pixcon-sr-resnet50-coco-800e). To evaluate it without pre-training, download it and continue with the steps below:
```shell
bash scripts/download_pretrained.sh
```

## Preparing for Evaluation
**Step 0.** Prepare the datasets.

* Assuming that COCO train/val sets have been downloaded already, download the [annotations](http://images.cocodataset.org/annotations/annotations_trainval2017.zip).

* Download [PASCAL VOC 2007](http://host.robots.ox.ac.uk/pascal/VOC/voc2007/VOCtrainval_06-Nov-2007.tar) and [2012](http://host.robots.ox.ac.uk/pascal/VOC/voc2012/VOCtrainval_11-May-2012.tar) train sets as well as [VOC 2007](http://host.robots.ox.ac.uk/pascal/VOC/voc2007/VOCtest_06-Nov-2007.tar) test set.

* For segmentation, follow mmsegmentation's [instruction](https://github.com/open-mmlab/mmsegmentation/blob/main/docs/en/user_guides/2_dataset_prepare.md#prepare-datasets) to add the augmented VOC labels (SBD) to VOC2012 and, optionally, to prepare Cityscapes.

**Step 1.** Link the datasets to where the detection and segmentation configs expect them. The Cityscapes argument is optional.
```shell
bash scripts/link_datasets.sh /data/path/to/coco /data/path/to/VOCdevkit /data/path/to/cityscapes
```

**Step 2.** Extract the backbone weights and convert them to detectron2 format. This writes `backbone.pth` (segmentation) and `detection.pkl` (detection) next to the checkpoint. For the downloaded model, it only does the conversion.
```shell
bash scripts/extract_backbone.sh pixcon_sr_resnet50-coslr-800e_coco 800
```

## Object Detection

We use [detectron2](https://github.com/facebookresearch/detectron2) for fine-tuning the pre-trained models on VOC detection and COCO detection tasks.

**VOC Detection** (Faster R-CNN R50-C4, 24k iterations)
```bash
bash scripts/voc_det_finetune.sh pixcon_sr_resnet50-coslr-800e_coco
```

**COCO Detection** (Mask R-CNN R50-FPN, 1x schedule)
```bash
bash scripts/coco_finetune.sh pixcon_sr_resnet50-coslr-800e_coco
```
Fine-tuning uses mixed precision by default, which takes about half the time of full precision and gives the same accuracy within seed noise.

## Semantic Segmentation
We use [mmsegmentation](https://github.com/open-mmlab/mmsegmentation) for fine-tuning pre-trained models on semantic segmentation tasks, with a total batch size of 16.

**VOC (aug) Segmentation**
```bash
bash scripts/voc_seg_finetune.sh pixcon_sr_resnet50-coslr-800e_coco
```

**Cityscapes Segmentation**
```bash
bash scripts/cityscapes_finetune.sh pixcon_sr_resnet50-coslr-800e_coco
```
