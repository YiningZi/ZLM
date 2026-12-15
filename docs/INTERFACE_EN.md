# English interface reference

The current release uses Chinese controls. This reference helps English-speaking users follow the existing workflow without changing Blender's language or installing an unofficial build.

| Chinese control | English meaning |
| --- | --- |
| 新增测量目标 | Add measurement target |
| 目标周长 | Target circumference |
| 衰减半径 | Falloff radius |
| 衰减 | Falloff |
| 仅影响相连项 | Connected only |
| 锁定截面法线 | Lock section normal |
| 调整当前目标 | Resize active target |
| 保留结果曲线 | Keep result curve |

## Before adjusting a mesh

- Save a copy of your model and verify its physical scale and scene units.
- Use Object Mode and inspect the measured section before resizing.
- Start with a small falloff radius. Connected falloff may still propagate through connected geometry.
- Inspect the result and use Ctrl+Z if needed.

## Reporting a problem

Include Blender and add-on versions, operating system, scene units, steps to reproduce, expected and actual results, and a minimal non-sensitive mesh if possible. Do not upload confidential client scans.

[Download](https://github.com/YiningZi/ZLM/releases/latest) · [Report an issue](https://github.com/YiningZi/ZLM/issues)
