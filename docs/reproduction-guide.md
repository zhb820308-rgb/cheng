# 复现指导（Reproduction Guide）

> 本文档提供完整的、可操作的步骤，指导他人从零开始复现本项目中的 VAE 超表面逆向设计流程，包括环境搭建、正向推理、逆向设计、CST 全波验证和结果分析。

---

## 一、前置条件

### 1.1 硬件要求

| 组件 | 最低要求 | 推荐配置 |
|---|---|---|
| CPU | 任意 x86-64 | 4 核以上 |
| 内存 | 8 GB | 16 GB |
| 磁盘 | 2 GB 可用空间 | SSD |
| GPU | 无（CPU 可运行推理） | NVIDIA GPU + CUDA |

### 1.2 软件要求

| 软件 | 版本 | 用途 | 是否必须 |
|---|---|---|---|
| Windows | 10/11 | 操作系统 | ✅ 是 |
| Python | 3.10 或 3.11 | VAE 推理与训练 | ✅ 是 |
| Git | 任意 | 代码管理 | 推荐 |
| CST Studio Suite | 2025 | 全波仿真验证 | ⚠️ 仅物理验证需要 |
| Lumerical FDTD | 任意 | 伴随法/DBS | ⚠️ 仅需运行那两模块时需要 |

### 1.3 项目文件清单

确保以下关键文件存在：

```text
d:\Xcheng\
├── vae_am\
│   ├── infer.py                    # 统一推理入口 ⭐
│   ├── test_forward.py             # 最小化正向测试
│   ├── prepare_spectrum.py         # 光谱格式转换
│   ├── compare_cst_spectra.py      # CST 对比工具
│   ├── saved_models\
│   │   ├── ep_193_encoder.pt       # ⭐ 编码器权重
│   │   └── ep_193_decoder.pt       # ⭐ 解码器权重
│   ├── models\
│   │   └── generative_models.py    # 模型定义
│   └── data_collect\
│       └── 1_cross.txt             # 测试用几何样本
├── requirements.txt
└── docs\
    ├── work-log.md
    ├── principles.md
    └── reproduction-guide.md       # 本文档
```


---

## 二、环境搭建（Step-by-Step）

### 2.1 创建 Python 虚拟环境

打开 PowerShell，依次执行：

```powershell
# 1. 进入项目根目录
cd d:\Xcheng

# 2. 创建虚拟环境（推荐 Python 3.11）
py -3.11 -m venv .venv

# 3. 激活虚拟环境
.\.venv\Scripts\Activate.ps1

# 4. 确认 Python 版本
python --version
# 应输出: Python 3.11.x
```

> **如果遇到执行策略错误**：先运行 `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser`

### 2.2 安装依赖

```powershell
# 升级 pip
python -m pip install --upgrade pip

# 安装项目依赖
python -m pip install -r requirements.txt
```

**验证安装**：

```powershell
python -c "import torch; import numpy; import matplotlib; print('All OK')"
# 应输出: All OK
```

### 2.3 验证模型权重

```powershell
# 确认权重文件存在且大小合理
dir vae_am\saved_models\

# 应看到:
# ep_193_encoder.pt  (~13 MB)
# ep_193_decoder.pt  (~9 MB)
```

---

## 三、正向推理：几何 → 光谱

### 3.1 最小化测试（验证环境是否正常）

```powershell
cd d:\Xcheng\vae_am
python test_forward.py
```

**预期输出**：
```
模型加载成功
预测光谱形状: (61, 3)
Rxx 前5个值: [0.9888, 0.9942, 0.9930, 0.9917, 0.9931]
Ryy 前5个值: [0.9937, 0.9972, 0.9965, 0.9946, 0.9945]
Rxy 前5个值: [0.0085, 0.0069, 0.0092, 0.0099, 0.0126]
潜变量 mu 前5个: [-2.024, -1.630, 0.460, -2.684, -0.921]
潜变量 std 前5个: [0.109, 0.102, 0.247, 0.101, 0.441]
正向推理测试完成!
```

### 3.2 使用 infer.py 做正向推理

```powershell
# 使用 txt 格式几何文件
python infer.py --mode forward --geo data_collect/1_cross.txt --output results/forward_cross

# 使用 CPU（没有 GPU 时）
python infer.py --mode forward --geo data_collect/1_cross.txt --output results/forward_cross --cpu

# 使用图片格式几何（自动缩放+二值化）
python infer.py --mode forward --geo my_geometry.png --output results/forward_from_image
```

**输出文件**：
- `predicted_spectrum.csv` — 61×3 预测光谱
- `predicted_spectrum.png` — 光谱曲线图

### 3.3 理解输出

| 列 | 物理含义 | 频率范围 | 典型值范围 |
|---|---|---|---|
| Rxx | x 偏振入射 → x 偏振反射（同偏振） | 40–100 THz，61 点 | 0.7–1.0 |
| Ryy | y 偏振入射 → y 偏振反射（同偏振） | 40–100 THz，61 点 | 0.7–1.0 |
| Rxy | y 偏振入射 → x 偏振反射（交叉偏振） | 40–100 THz，61 点 | 0.0–0.5 |

---

## 四、逆向设计：光谱 → 几何

### 4.1 准备目标光谱

**方法 A：从已有 CST 数据准备**

```powershell
python prepare_spectrum.py `
  --sxx d:\Xcheng\all_data\all_data\test\cross_data\spec\100cross_Sxx.txt `
  --syy d:\Xcheng\all_data\all_data\test\cross_data\spec\100cross_Syy.txt `
  --sxy d:\Xcheng\all_data\all_data\test\cross_data\spec\100cross_Sxy.txt `
  --output results/inverse_100\100_cross_target.csv
```

**方法 B：从正向推理结果获取**

正向推理结果可直接作为逆向目标：
```powershell
python infer.py --mode forward --geo data_collect/1_cross.txt --output results/forward_cross
# 然后使用 results/forward_cross/predicted_spectrum.csv 作为输入
```

**目标光谱格式要求**：
- CSV 格式，无表头或首行为 `# Rxx,Ryy,Rxy`
- 61 行 × 3 列（对应 40–100 THz，步长 1 THz）
- 数值范围 0–1（线性反射幅值）

### 4.2 运行逆向设计

```powershell
# 生成 5 个候选，阈值 0.025
python infer.py --mode inverse `
  --spec results/stability_t0025/target_spectrum.csv `
  --output results/my_inverse `
  --num 5 `
  --threshold 0.025 `
  --max-attempts 50000 `
  --cpu

# 参数说明：
#   --num 5           生成 5 个候选设计
#   --threshold 0.025 MAE 接受阈值（越小越严格）
#   --max-attempts    最大潜变量采样次数（防止死循环）
#   --cpu             使用 CPU（有 GPU 可省略此参数）
```

### 4.3 理解输出

输出目录下每个候选包含：

| 文件 | 内容 |
|---|---|
| `design_01_geo.txt` | 4096 个 0/1 像素（64×64 二值几何） |
| `design_01_geo.png` | 几何的可视化图像 |
| `design_01_pred_spec.csv` | VAE 编码器回代的预测光谱 |
| `design_01.png` | 目标 vs 预测光谱对比图 |

### 4.4 阈值选择建议

| 场景 | 推荐阈值 | 预期采样次数 | 说明 |
|---|---|---|---|
| 快速探索 | 0.05 | ~16 次 | 高接受率，快速获得多样设计 |

---

## 五、CST 全波验证（需要 CST Studio Suite）

### 5.1 前置准备

1. 确认 CST Studio Suite 已安装并可正常打开
2. 确认 CST 工程文件在 `changed_code/cst_macro/cst_macro/image_run_vae_single/`
3. 确认 Materials 树中存在：`mwgold`、`SiO2`、`PIXEL_MATERIAL`

### 5.2 单候选导入与仿真

```
步骤 1：在 CST 中打开 image_run_vae_single 对应工程
步骤 2：确认 Materials 树中有 PIXEL_MATERIAL
步骤 3：确认像素 z 位置（当前假设 z=200–250 nm）
步骤 4：执行 import_single_vae_candidate.mcr 的 Main 函数
步骤 5：等待频域求解完成（根据网格密度，可能需数分钟至数小时）
步骤 6：刷新结果树，确认 1D Results\S-Parameters 下有 4 条 TE/TM 曲线
```

### 5.3 导出结果

```
步骤 7：单独执行 export_existing_vae_results.mcr 的 Main 函数
步骤 8：确认在 d:\Xcheng\cst_results\design_01\ 下生成了：
        Sxx.txt, Sxy.txt, Syx.txt, Syy.txt
```

### 5.4 使用 compare_cst_spectra.py 对比

```powershell
python compare_cst_spectra.py `
  --sxx d:\Xcheng\cst_results\design_01\Sxx.txt `
  --syy d:\Xcheng\cst_results\design_01\Syy.txt `
  --sxy d:\Xcheng\cst_results\design_01\Sxy.txt `
  --target d:\Xcheng\vae_am\results\stability_t0025\target_spectrum.csv `
  --output d:\Xcheng\cst_results\design_01\comparison
```

**输出文件**：
- `cst_spectrum_linear.csv` — 线性幅值光谱（61×3）
- `cst_vs_target.csv` — 逐点对比表
- `metrics.json` — MAE/RMSE 指标
- `cst_vs_target.png` — 对比图

### 5.5 解读 CST 结果

```
MAE_CST_target = mean(|CST - target|) ≈ 0.146  # 预期范围
MAE_CST_VAE    = mean(|CST - VAE_pred|) ≈ 0.158 # 预期范围
```

| MAE 范围 | 判断 |
|---|---|
| < 0.10 | 设计较好，可进一步制造优化 |

---

## 六、完整工作流总结

```text
第一步：环境搭建
  ├─ Python 3.11 + venv + pip install -r requirements.txt
  └─ 确认 saved_models/ 权重存在且大小正常

第二步：准备目标光谱
  ├─ 方法 A：CST 原始数据 → prepare_spectrum.py → 61×3 CSV
  └─ 方法 B：正向推理结果 → predicted_spectrum.csv

第三步：逆向设计
  └─ infer.py --mode inverse → 候选几何 + 预测光谱 + 对比图

第四步：格式检查
  ├─ 4096 个像素 ✓
  ├─ 严格 0/1（无灰度值）✓
  └─ 填充率合理性（通常 10–25%）✓

第五步：CST 全波验证（可选但强烈推荐）
  ├─ 导入候选几何 → 频域求解 → 导出 Sxx/Syy/Sxy
  └─ compare_cst_spectra.py 对比 → MAE/RMSE 指标

第六步：结果分析
  └─ 比较 MAE_CST_target vs MAE_CST_VAE
      → 两者差距通常在 5-6 倍（代理模型偏乐观）
```

---

## 七、常见问题排查

### 7.1 模型加载失败

```
FileNotFoundError: Encoder 权重未找到
```

**解决**：确认 `vae_am/saved_models/ep_193_encoder.pt` 存在。如缺失，从 `changed_code/vae_am/vae_am/saved_models/` 复制到 `vae_am/saved_models/`。

### 7.2 Python 3.12 兼容性问题

```
ImportError: cannot import name 'xxx' from 'torch'
```

**解决**：降级到 Python 3.11，或安装兼容 PyTorch 2.3+ 的版本：
```powershell
pip install torch>=2.3 --index-url https://download.pytorch.org/whl/cpu
```

### 7.3 逆向设计找不到任何候选

```
[逆向推理] ⚠ 未找到满足阈值的设计
```

**排查步骤**：
1. 增大阈值：`--threshold 0.05`
2. 增大采样上限：`--max-attempts 100000`
3. 检查目标光谱是否 61×3 格式，值是否在 0–1 范围内
4. 确认目标光谱来自训练数据分布内的几何

### 7.4 CST 导出失败

```
Unable to find Resulttree item
```

**排查步骤**：
1. 确认仿真已完成（结果树中有 S-Parameters 数据）
2. 确认宏中的结果树路径与当前工程实际命名一致
3. 检查 `PIXEL_MATERIAL` 是否在 CST Materials 树中存在
4. 尝试手动从 CST GUI 导出结果

### 7.5 CST 光谱格式转换错误

CST 导出可能是 dB 或复数格式。`compare_cst_spectra.py` 会自动识别并转换：
- dB → 线性：`R = 10^(dB/20)` ✓（**不是** `10^(dB/10)`）
- 复数 → 幅值：`R = sqrt(Re² + Im²)` ✓

### 7.6 光谱列映射混淆

VAE 三列固定为：`Rxx, Ryy, Rxy`。如果 CST 的 S 参数以 TE/TM 命名：
- TE ≈ x 偏振（电场沿 x 方向）→ 对应 Rxx
- TM ≈ y 偏振（电场沿 y 方向）→ 对应 Ryy
- TE 入射 → TM 反射 → 对应 Rxy

---

## 八、进阶操作

### 8.1 多候选批量生成

```powershell
python infer.py --mode inverse `
  --spec target.csv --output results/batch_100 `
  --num 100 --threshold 0.03 --cpu --no-plot
```

### 8.2 重新训练 VAE（高级）

如需在新数据集上训练：
1. 修改 `vae_am/configs/config.json` 中的数据路径
2. 准备训练数据（几何 txt + 光谱文件，按 train/test 目录组织）
3. 运行：`cd vae_am && python trainers/train_model.py`

### 8.3 潜空间可视化

```powershell
cd vae_am/evaluate
python plot_manifold.py   # t-SNE 可视化潜空间分布
```

---

## 九、复现检查清单

在声称"复现成功"前，请逐一确认：

- [ ] Python 环境搭建成功，`import torch, numpy` 无错误
- [ ] `test_forward.py` 运行输出形状 `(61, 3)`
- [ ] `infer.py --mode forward` 可正常输出光谱 CSV 和 PNG
- [ ] `infer.py --mode inverse` 至少生成 1 个候选
- [ ] 候选几何为 4096 个严格 0/1 像素（无灰度值）
- [ ] 候选填充率在 5–50% 范围内
- [ ] （如有 CST）至少 1 个候选完成全波仿真
- [ ] （如有 CST）`compare_cst_spectra.py` 输出有效 MAE 值
- [ ] CST 全波 MAE 与 VAE 代理 MAE 的数量级差异已明确记录
