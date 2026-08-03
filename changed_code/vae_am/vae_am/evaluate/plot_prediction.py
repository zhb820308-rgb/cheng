import numpy as np
import os
import matplotlib.pyplot as plt
import torch

from models.generative_models import encoder_net, decoder_net
# from models.from_pc import encoder_net, decoder_net

os.environ['CUDA_VISIBLE_DEVICES'] = '0' # use gpu:0 as default

from utils.util import get_args, process_config
# import args
config = None
try:
    args = get_args(json_file='../configs/config.json')
    config = process_config(args.config)
except Exception as e:
    print("missing or invalid arguments %s" % e)
    exit(0)


def get_all_paths(root_dir, geo_types):
    all_geo_paths = list()
    all_spec_xx_paths = list()
    all_spec_yy_paths = list()
    all_spec_xy_paths = list()

    for geo in geo_types:
        for i in range(500):
            geo_path = os.path.join(root_dir, geo + '_data', 'geometry', str(i + 1) + '_' + geo + '_geo.txt')
            spec_xx_path = os.path.join(root_dir, geo + '_data', 'spec', str(i + 1) + geo + '_Sxx.txt')
            spec_yy_path = os.path.join(root_dir, geo + '_data', 'spec', str(i + 1) + geo + '_Syy.txt')
            spec_xy_path = os.path.join(root_dir, geo + '_data', 'spec', str(i + 1) + geo + '_Sxy.txt')

            all_geo_paths.append(geo_path)
            all_spec_xx_paths.append(spec_xx_path)
            all_spec_yy_paths.append(spec_yy_path)
            all_spec_xy_paths.append(spec_xy_path)

    return all_geo_paths, all_spec_xx_paths, all_spec_yy_paths, all_spec_xy_paths

def get_feed_data(geo_path, spec_xx_path, spec_yy_path, spec_xy_path):
    geo_data = np.loadtxt(geo_path)
    xx_data = np.loadtxt(spec_xx_path, skiprows=4)[:, 1][::4]  # 61 data points
    yy_data = np.loadtxt(spec_yy_path, skiprows=4)[:, 1][::4]
    xy_data = np.loadtxt(spec_xy_path, skiprows=4)[:, 1][::4]

    feed_geo = np.reshape(geo_data, [1, 1, 64, 64])  # channel size is 1
    feed_spec = np.stack([xx_data, yy_data, xy_data], axis=1)

    return feed_geo, feed_spec


def plot_spec_to_compare(ground_truth, predicted_spectra, save_fig=False, save_name='spec_compare'):
    """
    plot the prediction results

    """

    frequency_range = np.linspace(40, 100, 61)

    xx_spec = predicted_spectra[:, 0]
    yy_spec = predicted_spectra[:, 1]
    xy_spec = predicted_spectra[:, 2]

    true_xx = ground_truth[:, 0]
    true_yy = ground_truth[:, 1]
    true_xy = ground_truth[:, 2]

    # draw expected spectra
    main_plot = plt.figure()
    ax1 = main_plot.add_subplot(111)

    ax1.plot(frequency_range, true_xx, 'r-', lw=1.5, label='True $R_{xx}$')
    ax1.plot(frequency_range, true_yy, 'b-', lw=1.5, label='True $R_{yy}$')
    ax1.plot(frequency_range, true_xy, 'g-', lw=1.5, label='True $R_{xy}$')

    # draw predicted spectra
    ax1.scatter(frequency_range, xx_spec, s=30, label='Pred. $R_{xx}$', facecolors='none', edgecolors='r', linewidths=2)
    ax1.scatter(frequency_range, yy_spec, s=30, label='Pred. $R_{yy}$', facecolors='none', edgecolors='b', linewidths=2)
    ax1.scatter(frequency_range, xy_spec, s=30, label='Pred. $R_{xy}$', facecolors='none', edgecolors='g', linewidths=2)

    ax1.set_xticks(np.linspace(40, 100, 7))
    ax1.set_yticks(np.linspace(0, 1, 6))

    ax1.spines['top'].set_linewidth(1)
    ax1.spines['bottom'].set_linewidth(1)
    ax1.spines['left'].set_linewidth(1)
    ax1.spines['right'].set_linewidth(1)

    ax1.tick_params(direction='in', length=5, width=1, colors='k', labelsize=12)
    ax1.set_xlim(38, 102)
    ax1.set_ylim(-0.05, 1.05)

    ax1.set_xlabel('Frequency (THz)', fontdict={'size': 15, 'weight': 'bold'})
    ax1.set_ylabel('Reflectance', fontdict={'size': 15, 'weight': 'bold'})
    ax1.legend(loc='lower left', bbox_to_anchor=(0.65, 0.23), prop={'size': 10})


    if save_fig:
        plt.savefig(save_name + ".png", dpi=600, bbox_inches='tight', pad_inches=0)

    plt.show()
    # plt.close()


def plot_spec(spectra, save_fig=False, save_name='spec_compare'):
    """
    plot the prediction results

    """

    frequency_range = np.linspace(40, 100, 61)

    xx_spec = spectra[:, 0]
    yy_spec = spectra[:, 1]
    xy_spec = spectra[:, 2]


    # draw expected spectra
    main_plot = plt.figure()
    ax1 = main_plot.add_subplot(111)

    ax1.plot(frequency_range, xx_spec, 'r-', lw=2, label='True $R_{xx}$')
    ax1.plot(frequency_range, yy_spec, 'b-', lw=2, label='True $R_{yy}$')
    ax1.plot(frequency_range, xy_spec, 'g-', lw=2, label='True $R_{xy}$')

    ax1.set_xticks(np.linspace(40, 100, 7))
    ax1.set_yticks(np.linspace(0, 1, 6))

    ax1.spines['top'].set_linewidth(1.5)
    ax1.spines['bottom'].set_linewidth(1.5)
    ax1.spines['left'].set_linewidth(1.5)
    ax1.spines['right'].set_linewidth(1.5)

    ax1.tick_params(direction='in', length=6, width=1.5, colors='k', labelsize=16)
    ax1.set_xlim(37, 103)
    ax1.set_ylim(-0.05, 1.05)

    ax1.set_xlabel('Frequency (THz)', fontdict={'size': 17, 'weight': 'bold'})
    ax1.set_ylabel('Reflectance', fontdict={'size': 17, 'weight': 'bold'})
    ax1.legend(loc='lower left', bbox_to_anchor=(0.65, 0.23), prop={'size': 12})

    ax1_top = ax1.twiny()
    ax1_right = ax1.twinx()
    ax1_top.tick_params(direction='in', length=6, width=1.5, colors='k', labelsize=16)
    ax1_right.tick_params(direction='in', length=6, width=1.5, colors='k', labelsize=16)
    ax1_top.set_xlim(37, 103)
    ax1_right.set_ylim(-0.05, 1.05)
    # Turn off tick labels
    ax1_right.set_yticklabels([])
    ax1_top.set_xticklabels([])

    if save_fig:
        plt.savefig(save_name + ".png", dpi=600, bbox_inches='tight', pad_inches=0)

    # plt.show()
    plt.close()

def get_prediction(encoder, geo_path, spec_xx_path, spec_yy_path, spec_xy_path):
    with torch.no_grad():
        gt_geo, gt_spec = get_feed_data(geo_path, spec_xx_path, spec_yy_path, spec_xy_path)

        feed_geo = torch.from_numpy(gt_geo).float().to(device)

        pred_spec, _, _ = encoder(feed_geo)

        model_out = pred_spec.cpu().numpy()

        pred_spec = np.squeeze(model_out, axis=0)

    return gt_spec, pred_spec

def plot_save_spec(encoder, geo_path, spec_xx_path, spec_yy_path, spec_xy_path, save_name):

    # plot an save the pattern
    geo_data = np.loadtxt(geo_path)
    pattern = geo_data.reshape(64, 64)
    plt.figure()
    # full_frame()
    ax = plt.axes([0, 0, 1, 1], frameon=False)  # left, bottom, width, height
    ax.get_xaxis().set_visible(False)
    ax.get_yaxis().set_visible(False)
    plt.imshow(pattern, cmap='gray')
    # save original results
    plt.savefig(save_name+'_geo.png', dpi=300, bbox_inches='tight', pad_inches=0)
    plt.close()

    gt_spec, pred_spec = get_prediction(encoder, geo_path, spec_xx_path, spec_yy_path, spec_xy_path)

    plot_spec_to_compare(ground_truth=gt_spec, predicted_spectra=pred_spec, save_fig=True, save_name=save_name+'_compare')
    plot_spec(spectra=gt_spec, save_fig=True, save_name=save_name+'_gt')

def plot_save_inverse_all(encoder, root_path_geo, root_path_spec, save_path):

    for index in range(40):
        geo_path = os.path.join(root_path_geo, str(index + 1) + '.txt')
        spec_xx_path = os.path.join(root_path_spec, str(index + 1) + '_Sxx.txt')
        spec_yy_path = os.path.join(root_path_spec, str(index + 1) + '_Syy.txt')
        spec_xy_path = os.path.join(root_path_spec, str(index + 1) + '_Sxy.txt')

        plot_save_spec(encoder, geo_path, spec_xx_path, spec_yy_path, spec_xy_path, save_name=os.path.join(save_path, str(index)))


if __name__ == '__main__':
    # load model
    device = torch.device('cuda')  # use cuda

    encoder_net_path = 'E:\\za\\Course\\vae_am\\saved_models\\ep_193_encoder.pt'
    decoder_net_path = 'E:\\za\\Course\\vae_am\\saved_models\\ep_193_decoder.pt'

    encoder = encoder_net(spec_size=61, code_size=20).to(device)

    print("loading model weights ...")
    encoder.load_state_dict(torch.load(encoder_net_path))

    print("model loading complete ...")

    encoder.eval()

    ###############################################################################################################3
    # plot and save target spec
    root_dir = config.test_dir

    geo = 'hshape'
    index = 350

    geo_path = os.path.join(root_dir, geo + '_data', 'geometry', str(index + 1) + '_' + geo + '_geo.txt')
    spec_xx_path = os.path.join(root_dir, geo + '_data', 'spec', str(index + 1) + geo + '_Sxx.txt')
    spec_yy_path = os.path.join(root_dir, geo + '_data', 'spec', str(index + 1) + geo + '_Syy.txt')
    spec_xy_path = os.path.join(root_dir, geo + '_data', 'spec', str(index + 1) + geo + '_Sxy.txt')
    gt_geo, gt_spec = get_feed_data(geo_path, spec_xx_path, spec_yy_path, spec_xy_path)

    plot_save_spec(encoder, geo_path, spec_xx_path, spec_yy_path, spec_xy_path, save_name='source_spec')
