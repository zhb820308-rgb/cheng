# 100_cross 基准复现

这两个宏用于检查当前 CST 工程是否复现了 VAE 训练数据中的 `100_cross` 样本。

## CST 中的执行顺序

1. 打开当前 `image_run_vae_single` CST 工程，不要先运行候选结构宏。
2. 在 Materials、背景层和边界设置中确认它们与训练数据工程一致。
3. 运行 `import_100_cross_reference.mcr` 的 `Main`，等待求解完全结束。
4. 在结果树中确认四条结果存在：
   `1D Results\S-Parameters\SZmax(1),Zmax(1)`、
   `SZmax(1),Zmax(2)`、
   `SZmax(2),Zmax(1)`、
   `SZmax(2),Zmax(2)`。
5. 运行 `export_100_cross_reference.mcr` 的 `Main`。

输入几何固定为：

`D:\Xcheng\all_data\all_data\test\cross_data\geometry\100_cross_geo.txt`

输出目录固定为：

`D:\Xcheng\cst_results\baseline_100_cross\`

宏按训练批处理约定使用 `drude_gold`、像素 z 范围 `0..50 nm`、周期 `2000 nm`、64×64 像素和 y 轴翻转。不要把该宏直接用于 `design_01`，因为当前候选宏使用的是另一套假设。

## 导出后执行

在 PowerShell 中运行：

```powershell
py -3.11 D:\Xcheng\vae_am\compare_cst_spectra.py `
  --sxx D:\Xcheng\cst_results\baseline_100_cross\sxx.txt `
  --syy D:\Xcheng\cst_results\baseline_100_cross\syy.txt `
  --sxy D:\Xcheng\cst_results\baseline_100_cross\sxy.txt `
  --target D:\Xcheng\vae_am\results\inverse_100\100_cross_target.csv `
  --output D:\Xcheng\vae_am\results\inverse_100\baseline_cst_comparison
```

若基准曲线不能再现目标中的 46 THz 和 82 THz 共振，先暂停 VAE 候选搜索，排查材料、层叠、边界、端口基底和图样方向。