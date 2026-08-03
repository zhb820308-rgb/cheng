"""
VAE 超表面推理脚本
支持两种模式：
  - forward:  几何(64x64) → 光谱(61x3)    正向预测
  - inverse:  光谱(61x3)  → 几何(64x64)    逆向设计

用法示例：
  # 正向推理：输入几何 txt，预测光谱
  python infer.py --mode forward --geo data_collect/1_cross.txt --output results/forward

  # 逆向推理：输入目标光谱 csv，生成候选几何
  python infer.py --mode inverse --spec my_spectrum.csv --output results/inverse --num 20 --threshold 0.03

  # 使用 CPU 推理
  python infer.py --mode forward --geo data_collect/1_cross.txt --cpu

依赖：torch, numpy, matplotlib
"""

import argparse
import os
import sys
import numpy as np
import torch
import matplotlib.pyplot as plt

# 将当前目录加入路径，以便导入 models
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from models.generative_models import encoder_net, decoder_net


# ============================================================
# 1. 模型加载
# ============================================================

def load_models(device, spec_size=61, code_size=20):
    """
    加载预训练的 encoder 和 decoder 权重
    权重文件位于 vae_am/saved_models/
    """
    base_dir = os.path.dirname(os.path.abspath(__file__))
    encoder_path = os.path.join(base_dir, "saved_models", "ep_193_encoder.pt")
    decoder_path = os.path.join(base_dir, "saved_models", "ep_193_decoder.pt")

    if not os.path.exists(encoder_path):
        raise FileNotFoundError(f"Encoder 权重未找到: {encoder_path}")
    if not os.path.exists(decoder_path):
        raise FileNotFoundError(f"Decoder 权重未找到: {decoder_path}")

    encoder = encoder_net(spec_size=spec_size, code_size=code_size).to(device)
    decoder = decoder_net(spec_size=spec_size, code_size=code_size).to(device)

    encoder.load_state_dict(torch.load(encoder_path, map_location=device))
    decoder.load_state_dict(torch.load(decoder_path, map_location=device))

    encoder.eval()
    decoder.eval()

    print(f"[模型] 编码器权重: {encoder_path}")
    print(f"[模型] 解码器权重: {decoder_path}")
    print(f"[模型] spec_size={spec_size}, code_size={code_size}")

    return encoder, decoder


# ============================================================
# 2. 数据 I/O
# ============================================================

def load_geometry_txt(txt_path):
    """
    加载几何文件 (.txt)，期望包含 4096 个 0/1 数值
    返回 shape: (1, 1, 64, 64) 的 float32 tensor
    """
    data = np.loadtxt(txt_path).astype(np.float32)
    if data.size != 4096:
        raise ValueError(f"几何文件应包含 4096 个元素 (64×64)，实际为 {data.size}")
    geo = data.reshape(1, 1, 64, 64)
    # 二值化（容错处理）
    geo[geo > 0.5] = 1.0
    geo[geo <= 0.5] = 0.0
    return torch.from_numpy(geo)


def load_geometry_image(img_path):
    """
    加载几何图片 (.png/.jpg)，自动转为 64×64 二值图
    """
    from PIL import Image
    img = Image.open(img_path).convert('L')  # 灰度
    img = img.resize((64, 64))
    arr = np.array(img, dtype=np.float32) / 255.0
    arr[arr > 0.5] = 1.0
    arr[arr <= 0.5] = 0.0
    geo = arr.reshape(1, 1, 64, 64)
    return torch.from_numpy(geo)


def load_spectrum_csv(csv_path):
    """
    加载目标光谱文件 (.csv/.txt)
    期望格式：61 行 × 3 列 (Rxx, Ryy, Rxy)，无表头
    返回 shape: (1, 61, 3) 的 float32 numpy array
    """
    data = np.loadtxt(csv_path, delimiter=',', dtype=np.float32)
    # 如果只有一列，尝试用空格分隔
    if data.ndim == 1:
        data = np.loadtxt(csv_path, dtype=np.float32)
    if data.ndim == 1:
        # 可能是 183 个值 → reshape
        if data.size == 183:
            data = data.reshape(61, 3)
        else:
            raise ValueError(f"无法解析光谱文件，数据维度: {data.shape}")
    if data.shape != (61, 3):
        # 尝试转置
        if data.shape == (3, 61):
            data = data.T
        else:
            raise ValueError(f"光谱文件形状应为 (61, 3) 或 (3, 61)，实际为 {data.shape}")
    return data.reshape(1, 61, 3)


def save_geometry(geo_np, save_path, filename_prefix):
    """
    保存几何为 .txt 和 .png
    geo_np: (64, 64) numpy array
    """
    os.makedirs(save_path, exist_ok=True)
    # txt
    txt_path = os.path.join(save_path, f"{filename_prefix}.txt")
    np.savetxt(txt_path, geo_np.astype(int).flatten(), fmt='%d')
    # png
    png_path = os.path.join(save_path, f"{filename_prefix}.png")
    plt.imsave(png_path, geo_np, cmap='gray')
    return txt_path, png_path


def save_spectrum(spec_np, save_path, filename_prefix="predicted_spectrum"):
    """
    保存光谱为 .csv (61行 × 3列)
    spec_np: (61, 3) numpy array
    """
    os.makedirs(save_path, exist_ok=True)
    csv_path = os.path.join(save_path, f"{filename_prefix}.csv")
    header = "Rxx,Ryy,Rxy"
    np.savetxt(csv_path, spec_np, delimiter=',', header=header, fmt='%.6f')
    return csv_path


# ============================================================
# 3. 正向推理：几何 → 光谱
# ============================================================

def forward_inference(encoder, geo_tensor, device):
    """
    输入：geo_tensor (1, 1, 64, 64)
    输出：predicted_spectrum (61, 3) numpy array
    """
    geo_tensor = geo_tensor.to(device)
    with torch.no_grad():
        pred_spec, _, _ = encoder(geo_tensor)
    return pred_spec.cpu().numpy().squeeze(0)


def plot_forward_result(freq_range, pred_spec, save_path=None):
    """
    绘制正向推理的光谱结果
    """
    fig, ax = plt.subplots(figsize=(8, 5))
    ax.plot(freq_range, pred_spec[:, 0], 'r-', lw=1.5, label='$R_{xx}$')
    ax.plot(freq_range, pred_spec[:, 1], 'b-', lw=1.5, label='$R_{yy}$')
    ax.plot(freq_range, pred_spec[:, 2], 'g-', lw=1.5, label='$R_{xy}$')
    ax.set_xlabel('Frequency (THz)', fontsize=13)
    ax.set_ylabel('Reflectance', fontsize=13)
    ax.set_title('Predicted Spectrum', fontsize=14)
    ax.legend(loc='lower left')
    ax.set_xlim(38, 102)
    ax.set_ylim(-0.05, 1.05)
    ax.grid(True, alpha=0.3)
    fig.tight_layout()

    if save_path:
        os.makedirs(os.path.dirname(save_path), exist_ok=True)
        fig.savefig(save_path, dpi=150, bbox_inches='tight')
        print(f"[正向推理] 光谱图已保存: {save_path}")

    plt.show()


# ============================================================
# 4. 逆向推理：光谱 → 几何（阈值采样法）
# ============================================================

def inverse_inference(encoder, decoder, target_spec, device,
                      total_number=20, acc_threshold=0.05,
                      max_attempts=50000, verbose=True):
    """
    阈值采样法逆向设计
    :param target_spec:  (1, 61, 3) numpy array
    :param total_number:  需要生成的有效几何数量
    :param acc_threshold: MAE 误差阈值
    :param max_attempts:  最大采样尝试次数
    :return: list of (geometry_64x64, predicted_spec_61x3, mae)
    """
    target_tensor = torch.from_numpy(target_spec).float().to(device)

    results = []
    mean = np.zeros(20)
    cov = np.eye(20)

    i = 0
    while len(results) < total_number and i < max_attempts:
        z = np.random.multivariate_normal(mean, cov)
        z_tensor = torch.from_numpy(z).float().unsqueeze(0).to(device)

        with torch.no_grad():
            # 解码：光谱 + 潜变量 → 几何
            gen_geo = decoder(target_tensor, z_tensor)        # (1, 1, 64, 64)
            gen_geo_np = gen_geo.cpu().numpy().squeeze()

            # 二值化
            gen_binary = gen_geo_np.copy()
            gen_binary[gen_binary > 0.5] = 1.0
            gen_binary[gen_binary <= 0.5] = 0.0

            gen_binary_t = torch.from_numpy(gen_binary).float().unsqueeze(0).unsqueeze(0).to(device)

            # 编码器复核光谱
            pred_spec, _, _ = encoder(gen_binary_t)
            pred_spec_np = pred_spec.cpu().numpy().squeeze()

            # 计算误差
            mae = np.mean(np.abs(pred_spec_np - target_spec.squeeze()))

        if mae < acc_threshold:
            results.append((gen_binary, pred_spec_np, mae))
            if verbose:
                print(f"  [{len(results)}/{total_number}] 尝试 {i+1:5d} 次, 误差 = {mae:.5f}")

        i += 1
        if verbose and i % 2000 == 0:
            print(f"  ... 已尝试 {i} 次, 已找到 {len(results)} 个有效设计")

    if verbose:
        print(f"\n[逆向推理] 完成: 尝试 {i} 次, 找到 {len(results)} 个有效设计")
        if results:
            maes = [r[2] for r in results]
            print(f"[逆向推理] MAE 范围: [{min(maes):.5f}, {max(maes):.5f}], 均值: {np.mean(maes):.5f}")

    return results


def plot_inverse_results(freq_range, target_spec, results, save_dir, top_k=5):
    """
    绘制逆向设计结果：Top-K 的几何图与光谱对比
    """
    os.makedirs(save_dir, exist_ok=True)

    # 按 MAE 排序
    results_sorted = sorted(results, key=lambda x: x[2])

    target_spec_2d = target_spec.squeeze()

    for rank, (geo, pred_spec, mae) in enumerate(results_sorted[:top_k]):
        # 子图：左侧几何，右侧光谱
        fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(10, 4))

        # 几何图
        ax1.imshow(geo, cmap='gray', vmin=0, vmax=1)
        ax1.set_title(f'Design #{rank+1}  (MAE={mae:.4f})', fontsize=12)
        ax1.axis('off')

        # 光谱对比
        ax2.plot(freq_range, target_spec_2d[:, 0], 'r-', lw=2, label='Target $R_{xx}$')
        ax2.plot(freq_range, target_spec_2d[:, 1], 'b-', lw=2, label='Target $R_{yy}$')
        ax2.plot(freq_range, target_spec_2d[:, 2], 'g-', lw=2, label='Target $R_{xy}$')
        ax2.plot(freq_range, pred_spec[:, 0], 'r--', lw=1.5, alpha=0.7)
        ax2.plot(freq_range, pred_spec[:, 1], 'b--', lw=1.5, alpha=0.7)
        ax2.plot(freq_range, pred_spec[:, 2], 'g--', lw=1.5, alpha=0.7)
        ax2.set_xlabel('Frequency (THz)')
        ax2.set_ylabel('Reflectance')
        ax2.set_title('Spectrum Comparison')
        ax2.legend(fontsize=8)
        ax2.set_xlim(38, 102)
        ax2.set_ylim(-0.05, 1.05)
        ax2.grid(True, alpha=0.3)

        fig.tight_layout()
        fig.savefig(os.path.join(save_dir, f"design_{rank+1:02d}.png"), dpi=150)
        plt.close(fig)

        # 保存几何 txt 和光谱 csv
        save_geometry(geo, save_dir, f"design_{rank+1:02d}_geo")
        save_spectrum(pred_spec, save_dir, f"design_{rank+1:02d}_pred_spec")

    print(f"[逆向推理] Top-{top_k} 结果已保存至: {save_dir}")


# ============================================================
# 5. 命令行入口
# ============================================================

def main():
    parser = argparse.ArgumentParser(
        description="VAE 超表面推理：正向(几何→光谱) / 逆向(光谱→几何)",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
示例:
  python infer.py --mode forward --geo data_collect/1_cross.txt
  python infer.py --mode inverse --spec my_target.csv --num 20 --threshold 0.03
        """
    )
    parser.add_argument('--mode', type=str, required=True,
                        choices=['forward', 'inverse'],
                        help='推理模式: forward(几何→光谱) 或 inverse(光谱→几何)')
    parser.add_argument('--geo', type=str, default=None,
                        help='正向模式: 几何 txt 或 png 文件路径 (64×64)')
    parser.add_argument('--spec', type=str, default=None,
                        help='逆向模式: 目标光谱 csv/txt 文件路径 (61×3)')
    parser.add_argument('--output', type=str, default='./results',
                        help='输出目录 (默认: ./results)')
    parser.add_argument('--num', type=int, default=10,
                        help='逆向模式: 需要生成的有效设计数量 (默认: 10)')
    parser.add_argument('--threshold', type=float, default=0.05,
                        help='逆向模式: MAE 误差阈值 (默认: 0.05)')
    parser.add_argument('--max-attempts', type=int, default=50000,
                        help='逆向模式: 最大采样尝试次数 (默认: 50000)')
    parser.add_argument('--cpu', action='store_true',
                        help='强制使用 CPU 推理')
    parser.add_argument('--no-plot', action='store_true',
                        help='不显示绘图窗口')

    args = parser.parse_args()

    # 设备选择
    if args.cpu:
        device = torch.device('cpu')
    else:
        device = torch.device('cuda' if torch.cuda.is_available() else 'cpu')
    print(f"[设备] 使用: {device}")

    # 加载模型
    encoder, decoder = load_models(device, spec_size=61, code_size=20)

    # 频率范围
    freq_range = np.linspace(40, 100, 61)

    os.makedirs(args.output, exist_ok=True)

    # ---------- 正向推理 ----------
    if args.mode == 'forward':
        if args.geo is None:
            parser.error("正向模式需要 --geo 参数指定几何文件路径")
        if not os.path.exists(args.geo):
            raise FileNotFoundError(f"几何文件未找到: {args.geo}")

        print(f"\n{'='*50}")
        print(f"[正向推理] 输入几何: {args.geo}")

        # 加载几何
        ext = os.path.splitext(args.geo)[1].lower()
        if ext in ('.png', '.jpg', '.jpeg', '.bmp'):
            geo_tensor = load_geometry_image(args.geo)
            print(f"[正向推理] 从图片加载几何 (已 resize 为 64×64)")
        else:
            geo_tensor = load_geometry_txt(args.geo)

        # 推理
        pred_spec = forward_inference(encoder, geo_tensor, device)

        print(f"[正向推理] 预测光谱形状: {pred_spec.shape}")
        print(f"[正向推理] Rxx 范围: [{pred_spec[:, 0].min():.4f}, {pred_spec[:, 0].max():.4f}]")
        print(f"[正向推理] Ryy 范围: [{pred_spec[:, 1].min():.4f}, {pred_spec[:, 1].max():.4f}]")
        print(f"[正向推理] Rxy 范围: [{pred_spec[:, 2].min():.4f}, {pred_spec[:, 2].max():.4f}]")

        # 保存
        csv_path = save_spectrum(pred_spec, args.output, "predicted_spectrum")
        print(f"[正向推理] 光谱已保存: {csv_path}")

        # 绘图
        plot_path = os.path.join(args.output, "predicted_spectrum.png")
        if not args.no_plot:
            plot_forward_result(freq_range, pred_spec, save_path=plot_path)
        else:
            # 静默保存
            fig, ax = plt.subplots(figsize=(8, 5))
            ax.plot(freq_range, pred_spec[:, 0], 'r-', lw=1.5, label='$R_{xx}$')
            ax.plot(freq_range, pred_spec[:, 1], 'b-', lw=1.5, label='$R_{yy}$')
            ax.plot(freq_range, pred_spec[:, 2], 'g-', lw=1.5, label='$R_{xy}$')
            ax.set_xlabel('Frequency (THz)'); ax.set_ylabel('Reflectance')
            ax.set_title('Predicted Spectrum'); ax.legend()
            ax.set_xlim(38, 102); ax.set_ylim(-0.05, 1.05)
            fig.tight_layout(); fig.savefig(plot_path, dpi=150); plt.close(fig)
            print(f"[正向推理] 光谱图已保存: {plot_path}")

        print(f"{'='*50}\n")

    # ---------- 逆向推理 ----------
    elif args.mode == 'inverse':
        if args.spec is None:
            parser.error("逆向模式需要 --spec 参数指定目标光谱文件路径")
        if not os.path.exists(args.spec):
            raise FileNotFoundError(f"光谱文件未找到: {args.spec}")

        print(f"\n{'='*50}")
        print(f"[逆向推理] 目标光谱: {args.spec}")
        print(f"[逆向推理] 请求设计数: {args.num}, MAE 阈值: {args.threshold}")

        # 加载目标光谱
        target_spec = load_spectrum_csv(args.spec)
        print(f"[逆向推理] 目标光谱形状: {target_spec.shape}")

        # 保存目标光谱副本
        save_spectrum(target_spec.squeeze(), args.output, "target_spectrum")

        # 逆向推理
        results = inverse_inference(
            encoder, decoder, target_spec, device,
            total_number=args.num,
            acc_threshold=args.threshold,
            max_attempts=args.max_attempts,
            verbose=True
        )

        if len(results) == 0:
            print("\n[逆向推理] ⚠ 未找到满足阈值的设计。建议：")
            print("  - 增大阈值 (--threshold)")
            print("  - 增大最大尝试次数 (--max-attempts)")
            print("  - 检查目标光谱是否在训练数据分布内")
        else:
            # 绘图与保存
            plot_inverse_results(freq_range, target_spec, results, args.output, top_k=args.num)

            # 汇总
            maes = [r[2] for r in results]
            print(f"\n[逆向推理] 汇总:")
            print(f"  有效设计数: {len(results)}")
            print(f"  MAE 均值:   {np.mean(maes):.5f}")
            print(f"  MAE 最小:   {np.min(maes):.5f}")
            print(f"  MAE 最大:   {np.max(maes):.5f}")

        print(f"{'='*50}\n")


if __name__ == '__main__':
    main()