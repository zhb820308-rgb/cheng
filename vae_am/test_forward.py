"""快速测试正向推理"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

import torch
import numpy as np

from models.generative_models import encoder_net

device = torch.device('cpu')
base_dir = os.path.dirname(os.path.abspath(__file__))

# 加载模型
encoder = encoder_net(spec_size=61, code_size=20).to(device)
encoder_path = os.path.join(base_dir, "saved_models", "ep_193_encoder.pt")
encoder.load_state_dict(torch.load(encoder_path, map_location=device))
encoder.eval()
print("模型加载成功")

# 加载测试几何
geo_file = os.path.join(base_dir, "data_collect", "1_cross.txt")
geo_data = np.loadtxt(geo_file).astype(np.float32)
if geo_data.size != 4096:
    print(f"警告: 几何数据大小 = {geo_data.size}, 期望 4096")
geo = geo_data.reshape(1, 1, 64, 64)
geo_tensor = torch.from_numpy(geo)

# 推理
with torch.no_grad():
    pred_spec, mu, std = encoder(geo_tensor)

pred_spec = pred_spec.numpy().squeeze()
print(f"预测光谱形状: {pred_spec.shape}")
print(f"Rxx 前5个值: {pred_spec[:5, 0]}")
print(f"Ryy 前5个值: {pred_spec[:5, 1]}")
print(f"Rxy 前5个值: {pred_spec[:5, 2]}")
print(f"潜变量 mu 前5个: {mu.numpy().squeeze()[:5]}")
print(f"潜变量 std 前5个: {std.numpy().squeeze()[:5]}")
print("正向推理测试完成!")