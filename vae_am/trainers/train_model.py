import sys
sys.path.append('E:\\za\\Course\\vae_am')

import argparse
import torch

from torch.optim.lr_scheduler import ReduceLROnPlateau

from models.generative_models import encoder_net, decoder_net
import numpy as np
import os
import cv2
import copy

from utils.util import get_args, process_config
from utils.data_generation import get_geo

# 设置全局变量
os.environ['CUDA_VISIBLE_DEVICES'] = '0' # use gpu:0 as default
NUM_WORKERS = 0  # when debugging, set to 0

# import args
config = None
try:
    args = get_args(json_file='../configs/config.json')
    config = process_config(args.config)
except Exception as e:
    print("missing or invalid arguments %s" % e)
    exit(0)

# Reconstruction + KL divergence losses summed over all elements and batch
def vae_loss(recon_x, x, mu, sigma):
    recon_x = torch.clamp(recon_x, 1e-7, 1 - 1e-7)  # to avoid ML calculation results Nan

    marginal_likelihood = torch.sum(x * torch.log(recon_x) + (1 - x) * torch.log(torch.ones_like(recon_x) - recon_x), dim=[1, 2, 3])

    KL = -0.5 * torch.sum(1 + torch.log(1e-8 + sigma.pow(2)) - mu.pow(2) - sigma.pow(2), dim=1)

    reconstruction_loss = -torch.mean(marginal_likelihood)
    KL_loss = torch.mean(KL)

    return reconstruction_loss, KL_loss

def mse_loss(y_pred, y_true):
    """
    define the loss for forward prediction, model_out and target are tensors with the shape batch_size*spec_size_9
    """

    loss = torch.mean((y_pred - y_true)**2, dim=(1, 2)) # phase loss

    total_loss = torch.mean(loss)

    return total_loss

def reparameterize(mu, std):
    eps = torch.randn_like(std)
    return mu + eps*std

class full_model_trainer():
    def __init__(self, encoder_net, decoder_net):
        self.encoder = encoder_net
        self.decoder = decoder_net

    def reparameterize(self, mu, std):
        eps = torch.randn_like(std)
        return mu + eps*std

    def train_on_batch(self, x, y): # y is the required spectra
        pred_spec, mean, stddev = self.encoder(x)
        z = self.reparameterize(mean, stddev)
        input_decoder = torch.cat((z, y), dim=1)
        pred_design = self.decoder(input_decoder)
        return pred_design, pred_spec, mean, stddev

def train(config, encoder_model, decoder_model, device, train_loader, optimizer, epoch, log_dir_train_running):
    encoder_model.train()
    decoder_model.train()
    for batch_idx, (geos, specs) in enumerate(train_loader):
        geos = geos.to(device)
        optimizer.zero_grad()

        pred_specs, mean, stddev = encoder_model(geos)
        z = reparameterize(mean, stddev)

        specs = specs.to(device)

        pred_geos = decoder_model(specs, z)

        reconstruction_loss, KL_loss = vae_loss(pred_geos, geos, mean, stddev)
        prediction_loss = mse_loss(pred_specs, specs)

        A = 1e5 # scale factor for the prediction loss
        total_loss = reconstruction_loss + KL_loss + A * prediction_loss
        # total_loss = prediction_loss

        total_loss.backward()
        optimizer.step()
        if batch_idx % config.log_interval == 0:
            print('Train Epoch: {} [{}/{}]\tTotal Loss: {:.5f}\tReconstruction Loss: {:.5f}\tKL Loss: {:.5f}\tPrediction Loss: {:.5f}\t'.format(
                epoch, batch_idx, len(train_loader), total_loss.item(), reconstruction_loss.item(), KL_loss.item(), prediction_loss.item()))
            with open(log_dir_train_running, 'a') as log_file:
                log_file.write('{:.5f} {:.5f} {:.5f} {:.5f}\n'.format(total_loss, reconstruction_loss, KL_loss, prediction_loss))

def test(encoder_model, decoder_model, device, test_loader):

    encoder_model.eval()
    decoder_model.eval()

    test_loss = 0
    test_prediction_loss = 0
    test_reconstruction_loss = 0
    test_KL_loss = 0
    test_batch = 0

    with torch.no_grad():
        for geos, specs in test_loader:  # first supervised_num data in a batch has real labels
            geos = geos.to(device)

            pred_specs, mean, stddev = encoder_model(geos)
            z = reparameterize(mean, stddev)

            specs = specs.to(device)

            pred_geos = decoder_model(specs, z)

            reconstruction_loss, KL_loss = vae_loss(pred_geos, geos, mean, stddev)
            prediction_loss = mse_loss(pred_specs, specs)

            A = 1e5 # scale factor for the prediction loss
            loss = reconstruction_loss + KL_loss + A * prediction_loss

            test_loss += loss.item()
            test_reconstruction_loss += reconstruction_loss.item()
            test_KL_loss += KL_loss
            test_prediction_loss += prediction_loss

            test_batch += 1


    test_loss /= test_batch
    test_reconstruction_loss /= test_batch
    test_KL_loss /= test_batch
    test_prediction_loss /= test_batch

    return test_loss, test_reconstruction_loss, test_KL_loss, test_prediction_loss

class my_Dataset_train(torch.utils.data.Dataset):
    def __init__(self, root_dir, total_num, geo_types=('cross', 'hshape', 'srr')):
        self.root_dir = root_dir
        self.geo_types = geo_types
        self.total_num = total_num # 4500 data for each geometry for training

        self.all_geo_path, self.all_spec_xx_path, self.all_spec_yy_path, self.all_spec_xy_path = self.get_all_paths() # get all paths of the training data
        self.get_all_data()

    def get_all_paths(self):
        all_geo_paths = list()
        all_spec_xx_paths = list()
        all_spec_yy_paths = list()
        all_spec_xy_paths = list()

        for geo in self.geo_types:
            for i in range(self.total_num):
                geo_path = os.path.join(self.root_dir, geo + '_data', 'geometry', str(i+1) + '_' + geo + '_geo.txt')
                spec_xx_path = os.path.join(self.root_dir, geo + '_data', 'spec', str(i+1) + geo + '_Sxx.txt')
                spec_yy_path = os.path.join(self.root_dir, geo + '_data', 'spec', str(i+1) + geo + '_Syy.txt')
                spec_xy_path = os.path.join(self.root_dir, geo + '_data', 'spec', str(i+1) + geo + '_Sxy.txt')

                all_geo_paths.append(geo_path)
                all_spec_xx_paths.append(spec_xx_path)
                all_spec_yy_paths.append(spec_yy_path)
                all_spec_xy_paths.append(spec_xy_path)

        return all_geo_paths, all_spec_xx_paths, all_spec_yy_paths, all_spec_xy_paths

    def get_all_data(self):
        self.all_geo = list()
        self.all_spec = list()
        all_num = self.total_num * len(self.geo_types)
        for idx in range(all_num):

            if (idx+1) % 100 == 0:
                print('loading {}/{} ... '.format(idx+1, all_num))

            geo_path = self.all_geo_path[idx]
            spec_xx_path = self.all_spec_xx_path[idx]
            spec_yy_path = self.all_spec_yy_path[idx]
            spec_xy_path = self.all_spec_xy_path[idx]

            geo_data = np.loadtxt(geo_path)
            xx_data = np.loadtxt(spec_xx_path, skiprows=4)[:, 1][::4] # 61 data points
            yy_data = np.loadtxt(spec_yy_path, skiprows=4)[:, 1][::4]
            xy_data = np.loadtxt(spec_xy_path, skiprows=4)[:, 1][::4]

            feed_geo = np.reshape(geo_data, [1, 64, 64]) # channel size is 1
            feed_spec = np.stack([xx_data, yy_data, xy_data], axis=1)

            self.all_geo.append(feed_geo)
            self.all_spec.append(feed_spec)

    def get_rand_rot(self, feed_geo, feed_spec):
        rot = np.random.randint(4)

        if rot == 0:
            return feed_geo, feed_spec
        elif rot == 1:
            M = cv2.getRotationMatrix2D((32, 32), angle=90, scale=1)
            feed_geo[0, :, :] = cv2.warpAffine(feed_geo[0, :, :], M, (64, 64))
            feed_geo[feed_geo>=0.5] = 1 # binarize
            feed_geo[feed_geo<0.5] = 0

            xx, yy = copy.deepcopy(feed_spec[:, 0]), copy.deepcopy(feed_spec[:, 1])  # switch xx and yy in this case
            feed_spec[:, 0], feed_spec[:, 1] = yy, xx

            return feed_geo, feed_spec

        elif rot == 2:
            M = cv2.getRotationMatrix2D((32, 32), angle=90, scale=1)
            feed_geo[0, :, :] = cv2.warpAffine(feed_geo[0, :, :], M, (64, 64))
            feed_geo[feed_geo>=0.5] = 1 # binarize
            feed_geo[feed_geo<0.5] = 0

            return feed_geo, feed_spec

        elif rot == 3:
            M = cv2.getRotationMatrix2D((32, 32), angle=90, scale=1)
            feed_geo[0, :, :] = cv2.warpAffine(feed_geo[0, :, :], M, (64, 64))
            feed_geo[feed_geo>=0.5] = 1 # binarize
            feed_geo[feed_geo<0.5] = 0

            xx, yy = copy.deepcopy(feed_spec[:, 0]), copy.deepcopy(feed_spec[:, 1])  # switch xx and yy in this case
            feed_spec[:, 0], feed_spec[:, 1] = yy, xx

            return feed_geo, feed_spec
        else:
            raise Exception('rotation angle is incorrect!')

    def __len__(self):
        return self.total_num * len(self.geo_types)

    def __getitem__(self, idx):

        feed_geo = self.all_geo[idx]
        feed_spec = self.all_spec[idx]

        # online data augmentation by rotation
        feed_geo, feed_spec = self.get_rand_rot(feed_geo, feed_spec)

        return feed_geo.astype(np.float32), feed_spec.astype(np.float32)

class my_Dataset_test(torch.utils.data.Dataset):
    def __init__(self, root_dir, total_num, geo_types=('cross', 'hshape', 'srr')):
        self.root_dir = root_dir
        self.geo_types = geo_types
        self.total_num = total_num  # 3000 data for each geometry for training

        self.all_geo_path, self.all_spec_xx_path, self.all_spec_yy_path, self.all_spec_xy_path = self.get_all_paths() # get all paths of the training data
        self.get_all_data()

    def get_all_paths(self):
        all_geo_paths = list()
        all_spec_xx_paths = list()
        all_spec_yy_paths = list()
        all_spec_xy_paths = list()

        for geo in self.geo_types:
            for i in range(self.total_num):
                geo_path = os.path.join(self.root_dir, geo + '_data', 'geometry', str(i+1) + '_' + geo + '_geo.txt')
                spec_xx_path = os.path.join(self.root_dir, geo + '_data', 'spec', str(i+1) + geo + '_Sxx.txt')
                spec_yy_path = os.path.join(self.root_dir, geo + '_data', 'spec', str(i+1) + geo + '_Syy.txt')
                spec_xy_path = os.path.join(self.root_dir, geo + '_data', 'spec', str(i+1) + geo + '_Sxy.txt')

                all_geo_paths.append(geo_path)
                all_spec_xx_paths.append(spec_xx_path)
                all_spec_yy_paths.append(spec_yy_path)
                all_spec_xy_paths.append(spec_xy_path)

        return all_geo_paths, all_spec_xx_paths, all_spec_yy_paths, all_spec_xy_paths

    def get_all_data(self):
        self.all_geo = list()
        self.all_spec = list()
        all_num = self.total_num * len(self.geo_types)
        for idx in range(all_num):

            if (idx+1) % 100 == 0:
                print('loading {}/{} ... '.format(idx+1, all_num))

            geo_path = self.all_geo_path[idx]
            spec_xx_path = self.all_spec_xx_path[idx]
            spec_yy_path = self.all_spec_yy_path[idx]
            spec_xy_path = self.all_spec_xy_path[idx]

            geo_data = np.loadtxt(geo_path)
            xx_data = np.loadtxt(spec_xx_path, skiprows=4)[:, 1][::4] # 61 data points
            yy_data = np.loadtxt(spec_yy_path, skiprows=4)[:, 1][::4]
            xy_data = np.loadtxt(spec_xy_path, skiprows=4)[:, 1][::4]

            feed_geo = np.reshape(geo_data, [1, 64, 64]) # channel size is 1
            feed_spec = np.stack([xx_data, yy_data, xy_data], axis=1)

            self.all_geo.append(feed_geo)
            self.all_spec.append(feed_spec)

    def __len__(self):
        return self.total_num * len(self.geo_types)

    def __getitem__(self, idx):

        feed_geo = self.all_geo[idx]
        feed_spec = self.all_spec[idx]

        return feed_geo.astype(np.float32), feed_spec.astype(np.float32)


if __name__ == '__main__':
    training_data_num = 300
    test_data_num = 50

    geo_types_train = ['cross', 'hshape', 'srr']
    geo_types_test = ['cross', 'hshape', 'srr']

    log_dir = os.path.join(config.save_dir, 'vae model')
    if not os.path.exists(log_dir):
        os.mkdir(log_dir)

    log_dir_train_running = os.path.join(log_dir, 'log_loss_train_running.txt')
    with open(log_dir_train_running, 'w') as log_file_train_running:
        log_file_train_running.write('total_loss reconstruction_loss KL_loss prediction_loss\n')

    with open(os.path.join(log_dir, 'log_loss_train.txt'), 'w') as log_file_train:
        log_file_train.write('total_loss reconstruction_loss KL_loss prediction_loss\n')

    with open(os.path.join(log_dir, 'log_loss_test.txt'), 'w') as log_file_test:
        log_file_test.write('total_loss reconstruction_loss KL_loss prediction_loss\n')

    with open(os.path.join(log_dir, 'log_info.txt'), 'w') as log_info:
        log_info.write('running log interval is {}, batch size is {}, total training samples per batch is {}\n'. \
                       format(config.log_interval, config.batch_size, 3000 * len(geo_types_train)))
        log_info.write('initial learning rate is {}\n'.format(config.learning_rate))

    # random seed
    torch.manual_seed(1)

    device = torch.device('cuda') # use cuda
    # device = torch.device('cpu') # use cpu

    kwargs = {'num_workers': NUM_WORKERS, 'pin_memory': True}

    print('loading training dataset ...')
    train_dataset = my_Dataset_train(root_dir=config.train_dir, total_num=training_data_num, geo_types=geo_types_train)
    print('loading test dataset ...')
    test_dataset = my_Dataset_test(root_dir=config.test_dir, total_num=test_data_num, geo_types=geo_types_test)
    test_train_dataset = my_Dataset_test(root_dir=config.train_dir, total_num=training_data_num, geo_types=geo_types_train)
    print('train on {} samples, test on {} samples'.format(len(train_dataset), len(test_dataset)))

    train_loader = torch.utils.data.DataLoader(train_dataset,
        batch_size=config.batch_size, shuffle=True, drop_last=True, **kwargs)
    test_loader = torch.utils.data.DataLoader(test_dataset,
        batch_size=config.test_batch_size, shuffle=False, **kwargs)
    test_train_loader = torch.utils.data.DataLoader(test_train_dataset,
        batch_size=config.test_batch_size, shuffle=False, **kwargs)

    encoder_net = encoder_net(spec_size=61, code_size=20).to(device)
    decoder_net = decoder_net(spec_size=61, code_size=20).to(device)

    optimizer = torch.optim.Adam(params=list(encoder_net.parameters()) + list(decoder_net.parameters()),
                                 lr=config.learning_rate, weight_decay=0)

    scheduler = ReduceLROnPlateau(optimizer, mode='min', factor=0.2, patience=10, verbose=True)

    if not os.path.exists(config.save_dir):
        os.mkdir(config.save_dir)

    previous_test_loss = 1e6 # initiate to a big value
    update_count = 0 # for early stopping

    for epoch in range(1, config.epochs + 1):

        train(config, encoder_net, decoder_net, device, train_loader, optimizer, epoch, log_dir_train_running=log_dir_train_running)

        test_train_loss, test_train_reconstruction_loss, test_train_KL_loss, test_train_prediction_loss = \
            test(encoder_net, decoder_net, device, test_train_loader)
        print('\nTrain set: Average loss: {:.5f}, reconstruction loss: {:5f}, KL loss: {:5f}, prediction loss: {:5f}'
              .format(test_train_loss, test_train_reconstruction_loss, test_train_KL_loss, test_train_prediction_loss))

        with open(os.path.join(log_dir, 'log_loss_train.txt'), 'a') as log_file_train:
            log_file_train.write(
                '{:.5f} {:.5f} {:.5f} {:.5f}\n'.format(test_train_loss, test_train_reconstruction_loss,
                                                       test_train_KL_loss, test_train_prediction_loss))

        test_test_loss, test_test_reconstruction_loss, test_test_KL_loss, test_test_prediction_loss = \
            test(encoder_net, decoder_net, device, test_loader)
        print('\nTest set: Average loss: {:.5f}, reconstruction loss: {:5f}, KL loss: {:5f}, prediction loss: {:5f}'
              .format(test_test_loss, test_test_reconstruction_loss, test_test_KL_loss, test_test_prediction_loss))

        with open(os.path.join(log_dir, 'log_loss_test.txt'), 'a') as log_file_test:
            log_file_test.write(
                '{:.5f} {:.5f} {:.5f} {:.5f}\n'.format(test_test_loss, test_test_reconstruction_loss,
                                                       test_test_KL_loss, test_test_prediction_loss))

        ###########################################################################################
        scheduler.step(metrics=test_test_loss)
        update_count += 1

        if test_test_loss < previous_test_loss:
            torch.save(encoder_net.state_dict(), os.path.join(log_dir, "ep_{}_encoder".format(epoch) + ".pt"))
            torch.save(decoder_net.state_dict(), os.path.join(log_dir, "ep_{}_decoder".format(epoch) + ".pt"))

            ###########################################################################################
            previous_test_loss = test_test_loss
            update_count = 0

        if update_count == config.early_stopping_count:
            print('early stopping at {} epoch'.format(epoch))
            break

    log_file_train_running.close()
    log_file_train.close()
    log_file_test.close()
    log_info.close()
