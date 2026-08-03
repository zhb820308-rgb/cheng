import numpy as np
import os
import matplotlib.pyplot as plt
import torch

from models.generative_models import encoder_net, decoder_net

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

def get_feed_data(geo_path, spec_xx_path, spec_yy_path, spec_xy_path):
    geo_data = np.loadtxt(geo_path)
    xx_data = np.loadtxt(spec_xx_path, skiprows=4)[:, 1][::4]  # 61 data points
    yy_data = np.loadtxt(spec_yy_path, skiprows=4)[:, 1][::4]
    xy_data = np.loadtxt(spec_xy_path, skiprows=4)[:, 1][::4]

    feed_geo = np.reshape(geo_data, [1, 1, 64, 64])  # channel size is 1
    feed_spec = np.stack([xx_data, yy_data, xy_data], axis=1)

    return feed_geo, feed_spec

def binarize_image(image):
    # binarize a list of images
    image[image > 0.5] = 1
    image[image <= 0.5] = 0
    return image

def save_image_txt(image, path, txt_name, img_name):
    out_geo = np.reshape(image, [-1])
    out_geo.astype(int)
    np.savetxt(os.path.join(path, txt_name), out_geo, fmt='%d')
    plt.imsave(os.path.join(path, img_name), image * 255, cmap='gray')

def save_spec_txt(spec, path, spec_name):
    np.savetxt(os.path.join(path, spec_name), spec, fmt='%.5f')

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


def save_thresholding_retrieve(encoder, decoder, target_spec, root_path, device, total_number=10, acc_threshold=0.1):
    count = 0
    i = 0
    # set a standard multivariate normal distribution
    mean = np.zeros(20)
    cov = np.diag(np.ones(20))
    while True:
        code = np.random.multivariate_normal(mean=mean, cov=cov)
        code = np.expand_dims(code, axis=0)

        with torch.no_grad():

            code = torch.from_numpy(code).float().to(device)
            feed_target_spec = torch.from_numpy(target_spec).float().to(device)

            retrieved_design = decoder(feed_target_spec, code)

            # binarize image before feeding to predict spectra, retrieve_image is a list of one image element
            retrieved_design[0, 0, :, :] = binarize_image(retrieved_design[0, 0, :, :])

            predicted_spec, _, _ = encoder(retrieved_design)

        predicted_spec = predicted_spec.cpu().numpy()
        error = np.mean(np.abs(predicted_spec - target_spec))

        if error < acc_threshold:  # set up the error threshold here
            print('trying... {}, error = {}'.format(i + 1, error))
            count += 1
            saved_design = retrieved_design[0, 0, :, :].cpu().numpy()
            save_image_txt(image=saved_design, path=root_path, txt_name='{}.txt'.format(count),
                           img_name='{}.png'.format(count))
            saved_spec = predicted_spec[0, :, :]
            save_spec_txt(saved_spec, path=root_path, spec_name='{}_spec.txt'.format(count))

            plot_spec_to_compare(ground_truth=target_spec, predicted_spectra=predicted_spec[0, :, :])

        if count == total_number:
            break

        i += 1
        if i % 1000 == 0:
            print('{} samples have been tested'.format(i))


if __name__ == '__main__':
    # load model
    device = torch.device('cuda')  # use cuda
    encoder_net_path = 'E:\\za\\Course\\vae_am\\saved_models\\ep_193_encoder.pt'
    decoder_net_path = 'E:\\za\\Course\\vae_am\\saved_models\\ep_193_decoder.pt'

    encoder = encoder_net(spec_size=61, code_size=20).to(device)
    decoder = decoder_net(spec_size=61, code_size=20).to(device)

    print("loading model weights ...")
    encoder.load_state_dict(torch.load(encoder_net_path))
    decoder.load_state_dict(torch.load(decoder_net_path))

    print("model loading complete ...")

    encoder.eval()
    decoder.eval()

    root_dir = config.test_dir

    geo = 'cross'
    index = 1

    geo_path = os.path.join(root_dir, geo + '_data', 'geometry', str(index + 1) + '_' + geo + '_geo.txt')
    spec_xx_path = os.path.join(root_dir, geo + '_data', 'spec', str(index + 1) + geo + '_Sxx.txt')
    spec_yy_path = os.path.join(root_dir, geo + '_data', 'spec', str(index + 1) + geo + '_Syy.txt')
    spec_xy_path = os.path.join(root_dir, geo + '_data', 'spec', str(index + 1) + geo + '_Sxy.txt')
    gt_geo, gt_spec = get_feed_data(geo_path, spec_xx_path, spec_yy_path, spec_xy_path)


    save_path = './inverse_test_results'
    if not os.path.exists(save_path):
        os.mkdir(save_path)

    save_thresholding_retrieve(encoder, decoder, target_spec=gt_spec, root_path=save_path, device=device,
                               total_number=40, acc_threshold=0.025)
