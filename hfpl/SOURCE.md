# hfpl — 来源与导入状态

**当前状态：已导入实际源码快照。**

- 原仓库：https://github.com/arvijj/hfpl
- 核查日期：2026-12-03
- 论文编号：W24-0916
- 研究方向：叶面斑块
- 许可：MIT

## 许可说明

Retain original copyright and permission notice. This is a noncommercial research reference archive; all upstream licenses and third-party notices remain applicable.

核查依据：

- https://github.com/arvijj/hfpl/tree/1038a68f160c96ab746a7ef117b7ccad138b1397
- https://github.com/arvijj/hfpl/blob/1038a68f160c96ab746a7ef117b7ccad138b1397/LICENSE

## 实际快照

- 上游分支：`main`
- 固定提交：`1038a68f160c96ab746a7ef117b7ccad138b1397`
- 导入范围：整个仓库的已跟踪文件。指定子目录时，同时保留根目录文件。
- 已复制上游文件：149；其中代码文件：118。
- 上游源码按字节保留；未运行其安装、训练或其他程序。
- 超过 20 MiB 的文件、Git LFS 指针及对象、子模块和指向项目外部的软链接不在本快照内。
- 逐文件 SHA、实际省略项及统计：[`导入记录`](../import-reports/wacv2024-results/hfpl.json)。

## 原始输入清单（存档）

以下文字保留上传清单的原貌，其中“待下载”等历史描述不代表当前状态；以本页顶部及导入记录为准。

### 叶面斑块

W24-0916

High-Fidelity Pseudo-Labels for Boosting Weakly-Supervised Segmentation

- 弱监督伪掩膜实现。查看 CAM 推理、亲和传播与掩膜测试。 [源码仓库](https://github.com/arvijj/hfpl)
- 查看 [infer_aff_coco.py](https://github.com/arvijj/hfpl/blob/main/infer_aff_coco.py)、[infer_aff_voc.py](https://github.com/arvijj/hfpl/blob/main/infer_aff_voc.py)、[infer_cam_coco.py](https://github.com/arvijj/hfpl/blob/main/infer_cam_coco.py)。[MIT](https://github.com/arvijj/hfpl/blob/main/LICENSE)。
