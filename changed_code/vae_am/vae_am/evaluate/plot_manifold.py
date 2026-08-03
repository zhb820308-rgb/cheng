import sys
sys.path.append('../')
import os
import numpy as np
import matplotlib.pyplot as plt

import torch

from models.generative_models import encoder_net, decoder_net

from sklearn.manifold import TSNE
from utils.util import get_args, process_config

os.environ['CUDA_VISIBLE_DEVICES'] = '0' # use gpu:0 as default

# import args
config = None
try:
    args = get_args(json_file='../configs/config.json')
    config = process_config(args.config)
except Exception as e:
    print("missing or invalid arguments %s" % e)
    exit(0)

def get_all_paths(root_dir, geo_types, data_num):
    all_geo_paths = list()
    all_spec_xx_paths = list()
    all_spec_yy_paths = list()
    all_spec_xy_paths = list()

    for geo in geo_types:
        for i in range(data_num):
            geo_path = os.path.join(root_dir, geo + '_data', 'geometry', str(i+1) + '_' + geo + '_geo.txt')
            spec_xx_path = os.path.join(root_dir, geo + '_data', 'spec', str(i+1) + geo + '_Sxx.txt')
            spec_yy_path = os.path.join(root_dir, geo + '_data', 'spec', str(i+1) + geo + '_Syy.txt')
            spec_xy_path = os.path.join(root_dir, geo + '_data', 'spec', str(i+1) + geo + '_Sxy.txt')

            all_geo_paths.append(geo_path)
            all_spec_xx_paths.append(spec_xx_path)
            all_spec_yy_paths.append(spec_yy_path)
            all_spec_xy_paths.append(spec_xy_path)

    return all_geo_paths, all_spec_xx_paths, all_spec_yy_paths, all_spec_xy_paths

def get_feed_data_all(all_geo_path, all_spec_xx_path, all_spec_yy_path, all_spec_xy_path):
    feed_geo_list = list()
    feed_spec_list = list()
    for i in range(len(all_geo_path)):

        if i%100:
            print('loading data ... {}/{}'.format(i, len(all_geo_path)))

        geo_data = np.loadtxt(all_geo_path[i])
        xx_data = np.loadtxt(all_spec_xx_path[i], skiprows=4)[:, 1][::4]  # 61 data points
        yy_data = np.loadtxt(all_spec_yy_path[i], skiprows=4)[:, 1][::4]
        xy_data = np.loadtxt(all_spec_xy_path[i], skiprows=4)[:, 1][::4]

        feed_geo = np.reshape(geo_data, [1, 1, 64, 64])  # channel size is 1
        feed_spec = np.stack([xx_data, yy_data, xy_data], axis=1)

        feed_geo_list.append(feed_geo)
        feed_spec_list.append(feed_spec)

    feed_geo = np.concatenate(feed_geo_list, axis=0)
    feed_spec = np.concatenate(feed_spec_list, axis=0)

    return feed_geo, feed_spec

def generate_code(encoder, device, gt_geo, gt_spec):

    code_list = list()

    run_batch_size = 100
    total_points = gt_geo.shape[0]
    total_batch = int(total_points/run_batch_size)

    for batch_id in range(total_batch):

        print('running batch {}/{}'.format(batch_id, total_batch))

        feed_geo = gt_geo[batch_id*run_batch_size:(batch_id+1)*run_batch_size]
        feed_spec = gt_spec[batch_id*run_batch_size:(batch_id+1)*run_batch_size]

        with torch.no_grad():
            feed_geo = torch.from_numpy(feed_geo).float().to(device)

            pred_spec, mu, stddev = encoder(feed_geo)

            code_list.append(mu.cpu().numpy()) # use mu as the sampled points

    code = np.concatenate(code_list, axis=0)
    return code


def generate_shape_tag(data_num):
    cross_tag = np.zeros(data_num, dtype=int)
    hshape_tag = np.ones(data_num, dtype=int)
    srr_tag = np.ones(data_num, dtype=int) * 2
    shape_tag = np.concatenate([cross_tag, hshape_tag, srr_tag])
    return shape_tag


def save_manifold_image(path, embedding, tag, flag):

    main_plot = plt.figure()
    ax = main_plot.add_subplot(111)

    colors = ['red', 'green', 'blue']

    red_index = np.where(tag==0)
    green_index = np.where(tag == 1)
    blue_index = np.where(tag == 2)


    alpha = 0.3
    ax.scatter(embedding[red_index, 0], embedding[red_index, 1], c=colors[0], marker='o', edgecolor='none', label = 'cross',
               linewidths=0.2, alpha=alpha)
    ax.scatter(embedding[green_index, 0], embedding[green_index, 1], c=colors[1], marker='o', edgecolor='none', label='hshape',
               linewidths=0.2, alpha=alpha)
    ax.scatter(embedding[blue_index, 0], embedding[blue_index, 1], c=colors[2], marker='o', edgecolor='none', label='srr',
               linewidths=0.2, alpha=alpha)

    ax.spines['top'].set_linewidth(1.5)
    ax.spines['bottom'].set_linewidth(1.5)
    ax.spines['left'].set_linewidth(1.5)
    ax.spines['right'].set_linewidth(1.5)

    ax.tick_params(direction='in', length=5, width=1, colors='k', labelsize=8)
    ax.set_xlim(-60, 140)
    ax.set_ylim(-100, 120)
    ax.set_xticks(np.arange(-60, 140+20, 20))
    ax.set_yticks(np.arange(-100, 120+20, 20))

    ax.legend(loc='upper right', prop={'size': 9})

    ax.yaxis.set_ticks_position('both')
    ax.xaxis.set_ticks_position('both')

    ax.grid(True)
    ax.set_aspect('equal')

    plt.savefig(os.path.join(path, flag+'_manifold.png'), dpi=600, bbox_inches='tight', pad_inches=0)
    plt.show()


if __name__ == '__main__':
    data_num = 500
    # load model
    device = torch.device('cuda')  # use cuda

    encoder_net_path = 'E:\\za\\Course\\vae_am\\saved_models\\ep_193_encoder.pt'
    decoder_net_path = 'E:\\za\\Course\\vae_am\\saved_models\\ep_193_decoder.pt'

    encoder = encoder_net(spec_size=61, code_size=20).to(device)

    print("loading model weights ...")
    encoder.load_state_dict(torch.load(encoder_net_path))

    print("model loading complete ...")

    encoder.eval()

    root_dir = config.test_dir
    geo_types = ('cross', 'hshape', 'srr')

    all_geo_paths, all_spec_xx_paths, all_spec_yy_paths, all_spec_xy_paths = get_all_paths(root_dir, geo_types, data_num=data_num)
    gt_geo, gt_spec = get_feed_data_all(all_geo_paths, all_spec_xx_paths, all_spec_yy_paths, all_spec_xy_paths)

    code_u0 = generate_code(encoder=encoder, device=device, gt_geo=gt_geo, gt_spec=gt_spec)

    tag_shape = generate_shape_tag(data_num=data_num)

    print('computing TSNE embeddings for u0...')
    embedding_u0 = TSNE(n_components=2, learning_rate='auto', init='pca').fit_transform(code_u0)

    print('plotting scattering results....')

    save_path = './manifold_results'
    if not os.path.exists(save_path):
        os.mkdir(save_path)

    save_manifold_image(save_path, embedding_u0, tag=tag_shape, flag='1')

