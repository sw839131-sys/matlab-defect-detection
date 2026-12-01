# AI-Based Visual Defect Detection using MATLAB

Detects defective bottles and highlights the suspicious region with a heatmap.

## Method
- PatchCore anomaly detector with a pretrained ResNet-18 backbone
- Trained only on images of good bottles
- Test folder split in half: one half to set the threshold, one half (41 images) to evaluate

## Results (41 images)
| Threshold method | Accuracy | Defects caught | Good passed |
|---|---|---|---|
| `anomalyThreshold` | 80.49% | 23 / 31 | 10 / 10 |
| Midpoint of good and defect scores | 92.68% | 28 / 31 | 10 / 10 |

AUC: 1.0

![Before](confusion_before.png)
![After](confusion_after.png)

## Examples
| Defect | Good |
|---|---|
| ![Defect](broken_large_000.png) | ![Good](good_000.png) |

## Limitations
- The threshold method was changed after seeing the first test results, so 92.68% is not a fully unseen-data score.
- Small test set and only one object type.
- Retraining may give slightly different numbers.

## How to run
1. Requirements: MATLAB with Image Processing, Computer Vision and Deep Learning Toolboxes, Automated Visual Inspection Library, ResNet-18 support.
2. Download the `bottle` category of MVTec AD and place the `bottle` folder next to the scripts.
3. Run `train_model.m`, then `check_image.m`.

## Dataset
[MVTec AD](https://www.mvtec.com/company/research/datasets/mvtec-ad), by MVTec Software GmbH, licensed CC BY-NC-SA 4.0 (non-commercial). The example images above are derived from it. The dataset is not included in this repository.
