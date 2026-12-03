# WACV_2024 源码导入报告

核查日期：2026-12-03。

已导入 **24** 个实际源码快照；**21** 个项目仅保留来源链接；**0** 个导入失败。

已复制 **10,314** 个上游文件，其中 **7,233** 个代码文件；省略 **23** 个文件或子模块项。生成的来源说明和提交记录不计入这些数字。

代码文件按源码、脚本和 notebook 扩展名统计；上游文件总数包含原有 README、许可证、配置等。

## 导入范围与排除项

快照不包含 Git 历史、外部下载的模型权重/数据集、Git LFS 对象、子模块内容、超过 20 MiB 的文件及不安全的软链接。未运行任何上游安装、训练或推理程序；成功导入表示源码文件与固定提交相符，不表示已完成运行复现。

- `models`：仅 `official`, `orbit`, `tensorflow_models` 子目录及仓库根目录文件。

其余成功项目保留整个仓库的已跟踪文件，并应用上述排除规则。

## 项目结果

| 项目 | 状态 | 上游文件 | 代码文件 | 固定提交 / 原因 |
|---|---|---:|---:|---|
| [ControlAug](wacv2024-results/ControlAug.json) | 已导入 | 28 | 20 | `b4e330a1acaaabfb0912d5b08c482c0f8d31d0c9` |
| [IoU-AwareCalibration](wacv2024-results/IoU-AwareCalibration.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [refinable-rnn](wacv2024-results/refinable-rnn.json) | 已导入 | 42 | 34 | `0f2482f62de4f147115ef6bbaec035e09af35ea2` |
| [EResFD](wacv2024-results/EResFD.json) | 已导入 | 44 | 17 | `6ba3f1ff0ab25fb361d4874723a7367e3696a4a0` |
| [SSSAD](wacv2024-results/SSSAD.json) | 已导入 | 117 | 70 | `321fbb7a18ca2d7ec34e8ae00866a5e748d85aef` |
| [GKD](wacv2024-results/GKD.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [svit](wacv2024-results/svit.json) | 已导入 | 133 | 121 | `d2472c13e667f4ef4c098898faec2e6cbe6c8e01` |
| [DUA](wacv2024-results/DUA.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [SBCFormer](wacv2024-results/SBCFormer.json) | 已导入 | 19 | 15 | `a2ed517068c1e0e591547a0f0b56e25ac6e66296` |
| [Prototype-Mean-Teacher](wacv2024-results/Prototype-Mean-Teacher.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [SOLID](wacv2024-results/SOLID.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [NuSPM](wacv2024-results/NuSPM.json) | 已导入 | 28 | 23 | `62041c6a5710ae7bd77e4cf05bc1614e87054c34` |
| [EZAD](wacv2024-results/EZAD.json) | 已导入 | 659 | 638 | `a66287c776ec7d50e9c4dcc0176581d5ffee0cd3` |
| [GSES](wacv2024-results/GSES.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [SPSRC](wacv2024-results/SPSRC.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [msl-recognition](wacv2024-results/msl-recognition.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [DIDEX](wacv2024-results/DIDEX.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [GTP-ViT](wacv2024-results/GTP-ViT.json) | 已导入 | 23 | 18 | `97a117814d0ff99edbbe34bec12e851db4be2eb5` |
| [PixCon](wacv2024-results/PixCon.json) | 已导入 | 517 | 441 | `b2353e902dda979732881ca6bed57734f93e0cdc` |
| [TPSeNCE](wacv2024-results/TPSeNCE.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [LP-OVOD](wacv2024-results/LP-OVOD.json) | 已导入 | 225 | 211 | `133d26a89f28be068f75d46c0b750554b249ca64` |
| [cl-teacher-adaptation](wacv2024-results/cl-teacher-adaptation.json) | 已导入 | 125 | 113 | `1383e7aab6d4df8aab8655d0c5841a99bc4fd628` |
| [EPASS](wacv2024-results/EPASS.json) | 已导入 | 1298 | 162 | `98f1370323e13d65e762ac9bee472630b93cdf10` |
| [anomalib](wacv2024-results/anomalib.json) | 已导入 | 1756 | 1125 | `0b5b91d005df8d3ff76a6fd981d946e9fa20d51f` |
| [beyond-iou](wacv2024-results/beyond-iou.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [GuidedDistillation](wacv2024-results/GuidedDistillation.json) | 已导入 | 127 | 88 | `b48f2a81578a763a93464daf3b1b1b69137edfae` |
| [MEGANet](wacv2024-results/MEGANet.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [hfpl](wacv2024-results/hfpl.json) | 已导入 | 149 | 118 | `1038a68f160c96ab746a7ef117b7ccad138b1397` |
| [BPKD](wacv2024-results/BPKD.json) | 已导入 | 44 | 31 | `83014fa25316390800bca1ffd93f5347b3ef29f2` |
| [wsss_small_object_matters](wacv2024-results/wsss_small_object_matters.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [PatchRefineNet](wacv2024-results/PatchRefineNet.json) | 已导入 | 101 | 60 | `6db9315f7d22e60f71e36afa68738eb568903ee1` |
| [models](wacv2024-results/models.json) | 已导入 | 2474 | 1866 | `bdd08ddf6f23b0ee43f18dc3c531b0ca3daff9cd` |
| [FMA-WSSS](wacv2024-results/FMA-WSSS.json) | 已导入 | 954 | 935 | `e61d7d75abbfcc8e362b9a7a20e091ae8da95ca1` |
| [PLPB](wacv2024-results/PLPB.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [OVeNet](wacv2024-results/OVeNet.json) | 已导入 | 107 | 59 | `d1d5935b15b0ce6686358e14966f23d2ff9105e3` |
| [MetaSeg](wacv2024-results/MetaSeg.json) | 已导入 | 1197 | 1006 | `acc5b0b3e8a75cb460372f3a07ac05e347ac19bc` |
| [SSM-SAM](wacv2024-results/SSM-SAM.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [DoViT-code](wacv2024-results/DoViT-code.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [WSS_POLE](wacv2024-results/WSS_POLE.json) | 已导入 | 135 | 53 | `094f19b1fc10be4a962627e18a19ddf4fe34f0a3` |
| [G-CASCADE](wacv2024-results/G-CASCADE.json) | 仅链接 | 0 | 0 | License at LICENSE is not an independently reviewed exact custom grant or a recognized standard redistribution grant. Source link only; manual review needed. |
| [MIST](wacv2024-results/MIST.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [FreMIM](wacv2024-results/FreMIM.json) | 已导入 | 12 | 9 | `67c1c0c5bcd6c070559f085bc16d879eccc962cb` |
| [DeTTA](wacv2024-results/DeTTA.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [MCC](wacv2024-results/MCC.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |
| [clip-diy](wacv2024-results/clip-diy.json) | 仅链接 | 0 | 0 | No explicit root-level or selected-module license file was found at the specified commit. Redistribution not verified; source link only. |

## 逐项省略记录

具体路径、原因及原 blob SHA 见各项目 JSON 记录的 `omitted` 字段；`files` 字段列出实际复制的全部文件和原始 blob SHA。
