# 智能算法驱动的光子学设计代码

本仓库整理了论文/课程内容对应的光子学逆向设计实现，主要包含伴随法拓扑优化、直接二元搜索、VAE 辅助超表面逆向设计，以及 CST Studio Suite 参数化全波仿真宏。

## 目录

```text
.
├── changed_code/                 # 论文实现及修改后的代码
│   ├── adjoint_lumerical/        # Lumerical FDTD 伴随法 WDM 优化
│   ├── binary_search/            # Lumerical FDTD 直接二元搜索 PBS
│   ├── cst_macro/                # CST 建模、仿真和结果导出宏
│   ├── vae_am/                   # VAE 超表面模型、训练和评估
│   └── WDM.py                    # 伴随法顶层入口
├── vae_am/                       # 可独立运行的 VAE 副本及推理工具
├── docs/                         # 📚 项目文档
│   ├── work-log.md               # 工作记录：做了什么
│   ├── principles.md             # 实现原理与设计原因
│   └── reproduction-guide.md     # 复现指导（Step-by-Step）
├── all_data/                     # 数据集/数据副本
├── binary_search/                # 原始二元搜索代码副本
├── 智能算法驱动的光子学设计与应用...pdf  # 课程资料
├── 分析.md                       # 代码架构、功能和复核结果分析
├── requirements.txt              # Python 依赖
└── README.md
```

`changed_code` 是本项目的主要参考目录。根目录 `vae_am` 是当前已经验证过 Python 推理链路的副本；两个目录中的模型文件和关键 VAE 文件已在分析中核对过一致性。

## 已实现的功能

### 1. VAE 超表面逆向设计

`vae_am` 学习 64×64 二值几何与 61×3 光谱之间的关系。三列光谱按代码约定为 `Rxx`、`Ryy`、`Rxy`，对应 40--100 THz 的 61 个频率点。

- 正向推理：`64×64` 几何 → `61×3` 光谱；
- 逆向设计：目标光谱 + 随机潜变量 → 多个候选二值几何；
- 编码器输出光谱预测、20 维潜变量均值和标准差；
- 解码器输出候选几何；
- 支持保存 `.txt`、`.png` 几何和 `.csv` 光谱结果。

### 2. 伴随法拓扑优化

`changed_code/adjoint_lumerical` 使用 Lumerical FDTD 的正向/伴随仿真计算梯度，并通过 Adam 优化器优化连续介电常数分布，目标是 WDM 器件的多波长模式匹配。该模块还包含梯度检查和最终结果验证逻辑。

### 3. 直接二元搜索

`changed_code/binary_search` 对二值像素逐个翻转，通过 Lumerical 仿真评估偏振分束器 PBS 的目标函数，保留能够提升 TE/TM 透射性能的像素修改。

### 4. CST 全波复核

`changed_code/cst_macro` 使用 CST 宏将 4096 个二值像素转换为三维 Brick，运行频域全波仿真并导出四个偏振 S 参数：`Sxx`、`Sxy`、`Syx`、`Syy`。其中 `image_run_vae_single` 下提供单候选导入和独立结果导出宏，适合先验证一个 VAE 候选，再进行批处理。

## 环境要求

### Python

- Windows 10/11；
- Python 3.10 或 3.11 更适合当前 PyTorch 生态；Python 3.12 也可能运行推理，但需要选择兼容的 PyTorch/科学计算包；
- CPU 可以运行 VAE 推理，GPU 可显著提高训练和批量逆向采样速度；
- 推荐在仓库根目录创建虚拟环境：

```powershell
py -3.11 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
```

### 外部软件

以下模块不能只通过 pip 安装完成：

- `changed_code/adjoint_lumerical` 需要 Lumerical FDTD/MODE 和可用的 `lumapi` Python 接口；
- `changed_code/binary_search` 需要 Lumerical API 及对应仿真环境；
- `changed_code/cst_macro` 需要 CST Studio Suite，`.cst` 工程中的材料、端口、边界、网格和结果树必须与代码假设一致。

## VAE 使用方法

进入 VAE 目录：

```powershell
cd vae_am
```

### 正向推理

输入包含 4096 个数值的几何 txt 文件，输出预测光谱和图像：

```powershell
python infer.py --mode forward `
  --geo data_collect/1_cross.txt `
  --output results/forward_cross
```

使用 CPU：

```powershell
python infer.py --mode forward --geo data_collect/1_cross.txt --cpu
```

也可以使用 64×64 的 PNG/JPG 几何图像；脚本会转灰度、缩放并按 0.5 阈值二值化。

### 逆向设计

输入一个无表头或标准 61×3 CSV 光谱，三列应为 `Rxx,Ryy,Rxy`：

```powershell
python infer.py --mode inverse `
  --spec results/stability_t0025/target_spectrum.csv `
  --output results/inverse `
  --num 20 `
  --threshold 0.03 `
  --max-attempts 50000
```

逆向 MAE 是候选几何经过同一个 VAE 编码器回代后与目标光谱的误差，不是独立 CST 全波误差。候选进入物理验证前，应检查：4096 个像素是否严格为 0/1、最小线宽/间隙是否可制造，以及几何方向是否与 CST 坐标约定一致。

### 最小化正向测试

```powershell
python test_forward.py
```

模型权重默认位于 `vae_am/saved_models/`：

```text
ep_193_encoder.pt
ep_193_decoder.pt
```

## CST 单样本复核流程

推荐只从一个候选开始，不要直接运行原始的 100 样本批处理宏：

1. 在 CST 中备份并打开对应 `image_run.cst` 工程；
2. 确认 Materials 树中的像素材料名称、层叠和 z 坐标；
3. 执行 `changed_code/cst_macro/cst_macro/image_run_vae_single/Model/3D/import_single_vae_candidate.mcr`；
4. 等待频域求解完成并确认结果树中的四个 TE/TM 结果；
5. 独立执行同目录的 `export_existing_vae_results.mcr`；
6. 将 CST 导出的四条曲线整理到 40--100 THz、61 个点后，与 VAE/目标光谱比较。

CST 导出的 `Magnitude / dB` 若要与 VAE 的线性幅值比较，应使用：

```text
R_linear = 10 ** (Magnitude_dB / 20)
```

当前仓库中 `design_01` 的复核结果和限制条件已记录在 [分析.md](分析.md) 第十三节。

## 重要限制

- 配置文件中的部分训练、日志和数据路径仍是原作者机器上的绝对路径，重新训练前必须修改 `vae_am/configs/config.json`；
- Lumerical 代码中的仿真路径和 API 依赖不能脱离商业软件直接运行；
- CST 宏中的材料名、几何 z 层叠和结果树名称必须以当前 CST 工程为准；
- VAE 的闭环 MAE 只能说明代理模型内部一致性，最终器件性能必须通过独立全波仿真确认；
- 当前分析主要比较反射幅值，尚未覆盖相位、能量守恒和网格收敛。

## 相关文档

- [分析.md](分析.md)：完整架构、数据流、修改点、运行验证和 CST 复核结果；
- [docs/work-log.md](docs/work-log.md)：工作记录，记录了从项目接手到完成的全过程；
- [docs/principles.md](docs/principles.md)：实现原理与设计原因，详细解释每种方法的选择理由和架构决策；
- [docs/reproduction-guide.md](docs/reproduction-guide.md)：复现指导，提供 Step-by-Step 操作步骤；
- [.agents/skills/intelligent-photonics-design/SKILL.md](.agents/skills/intelligent-photonics-design/SKILL.md)：光子学智能算法知识库与方法说明。
