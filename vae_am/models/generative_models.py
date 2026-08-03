from __future__ import print_function
import torch
import torch.nn as nn
import torch.nn.functional as F
import math


class conv2d_block(nn.Module):
    def __init__(self, channels): # output has the same dimension
        super(conv2d_block, self).__init__()
        self.conv1 = nn.Conv2d(in_channels=channels[0], out_channels=channels[1], kernel_size=3, stride=1, padding='same')
        self.conv2 = nn.Conv2d(in_channels=channels[1], out_channels=channels[2], kernel_size=3, stride=1, padding='same')
        self.conv3 = nn.Conv2d(in_channels=channels[2], out_channels=channels[3], kernel_size=3, stride=1, padding='same')

        self.bn1 = nn.BatchNorm2d(num_features=channels[1])
        self.bn2 = nn.BatchNorm2d(num_features=channels[2])
        self.bn3 = nn.BatchNorm2d(num_features=channels[3])

    def forward(self, x):
        identity = x

        out = self.conv1(x)
        out = self.bn1(out)
        out = F.leaky_relu(out, negative_slope=0.01)

        out = self.conv2(out)
        out = self.bn2(out)
        out = F.leaky_relu(out, negative_slope=0.01)

        out = self.conv3(out)
        out = self.bn3(out)
        out += identity
        out = F.leaky_relu(out, negative_slope=0.01)
        return out


class encoder_net(nn.Module): # resnet architecture
    def __init__(self, spec_size, code_size):
        super(encoder_net, self).__init__()

        self.spec_size = spec_size
        self.code_size = code_size

        self.conv_input = nn.Conv2d(in_channels=1, out_channels=32, kernel_size=3, stride=1, padding='same')
        self.bn_input = nn.BatchNorm2d(num_features=32)

        self.conv_block1 = conv2d_block([32, 32, 32, 32])
        self.pooling1 = nn.MaxPool2d(kernel_size=2)
        self.convb1_b2 = nn.Conv2d(in_channels=32, out_channels=64, kernel_size=3, stride=1, padding='same')
        self.bn_b1_b2 = nn.BatchNorm2d(num_features=64)

        self.conv_block2 = conv2d_block([64, 64, 64, 64])
        self.pooling2 = nn.MaxPool2d(kernel_size=2)
        self.convb2_b3 = nn.Conv2d(in_channels=64, out_channels=128, kernel_size=3, stride=1, padding='same')
        self.bn_b2_b3 = nn.BatchNorm2d(num_features=128)

        self.conv_block3 = conv2d_block([128, 128, 128, 128])
        self.pooling3 = nn.MaxPool2d(kernel_size=2)
        self.convb3_b4 = nn.Conv2d(in_channels=128, out_channels=256, kernel_size=3, stride=1, padding='same')
        self.bn_b3_b4 = nn.BatchNorm2d(num_features=256)

        self.conv_block4 = conv2d_block([256, 256, 256, 256])
        self.convb4_out = nn.Conv2d(in_channels=256, out_channels=self.spec_size*3, kernel_size=3, stride=1, padding='same')
        self.bn_b4_out = nn.BatchNorm2d(num_features=self.spec_size*3)
        self.avg_pool_out = nn.AvgPool2d(kernel_size=8)

        # self.fc_spec1 = nn.Linear(512, 512)
        # self.bn_spec1 = nn.BatchNorm1d(num_features=512)
        # self.fc_spec2 = nn.Linear(512, self.spec_size*3)
        self.gru = nn.GRU(input_size=64, hidden_size=32, num_layers=1, batch_first=True,
                          bidirectional=True)  # (batch, seq_len, input_size)
        self.out_fc = nn.Linear(32*2, 1)  # 2 for bidirectional gru

        self.fc_gaussian1 = nn.Linear(self.spec_size*3, 512)
        self.bn_gaussian1 = nn.BatchNorm1d(num_features=512)
        self.fc_gaussian2 = nn.Linear(512, self.code_size*2)

    def forward(self, x):
        x = self.conv_input(x)
        x = self.bn_input(x)
        x = F.leaky_relu(x, negative_slope=0.01)

        x = self.conv_block1(x)
        x = self.pooling1(x)
        x = self.convb1_b2(x)
        x = self.bn_b1_b2(x)
        x = F.leaky_relu(x, negative_slope=0.01)

        x = self.conv_block2(x)
        x = self.pooling2(x)
        x = self.convb2_b3(x)
        x = self.bn_b2_b3(x)
        x = F.leaky_relu(x, negative_slope=0.01)

        x = self.conv_block3(x)
        x = self.pooling3(x)
        x = self.convb3_b4(x)
        x = self.bn_b3_b4(x)
        x = F.leaky_relu(x, negative_slope=0.01)

        x = self.conv_block4(x)
        x = self.convb4_out(x)
        x = self.bn_b4_out(x)
        x = F.leaky_relu(x, negative_slope=0.01)
        # x = self.avg_pool_out(x)

        # x = x.view(-1, 512) # remove excessive dimensions
        gaussian_params = self.avg_pool_out(x)
        gaussian_params = gaussian_params.view(-1, self.spec_size*3)

        spec_gru = torch.reshape(x, (x.shape[0], x.shape[1], x.shape[2]*x.shape[3]))
        # specs = self.fc_spec1(x)
        # specs = self.bn_spec1(specs)
        # x = F.leaky_relu(x, negative_slope=0.01)
        # specs = self.fc_spec2(specs)
        specs, _ = self.gru(spec_gru)

        specs = self.out_fc(specs)
        out_specs = specs.view(-1, self.spec_size, 3)


        gaussian_params = self.fc_gaussian1(gaussian_params)
        gaussian_params = self.bn_gaussian1(gaussian_params)
        gaussian_params = F.leaky_relu(gaussian_params, negative_slope=0.01)

        gaussian_params = self.fc_gaussian2(gaussian_params)

        # The mean parameter is unconstrained
        mean = gaussian_params[:, :self.code_size]
        # The standard deviation must be positive. Parametrize with a softplus and
        # add a small epsilon for numerical stability, https://pytorch.org/docs/stable/generated/torch.nn.Softplus.html
        stddev = 1e-6 + F.softplus(gaussian_params[:, self.code_size:])

        return out_specs, mean, stddev


class decoder_net(nn.Module):
    """
    define the decoder network, input is the code z and required specs, output is the design geometry
    """
    def __init__(self, spec_size, code_size):
        super(decoder_net, self).__init__()

        self.spec_size = spec_size
        self.code_size = code_size

        self.fc_input = nn.Linear(self.spec_size*3 + self.code_size, 8*8*64)
        self.bn_input = nn.BatchNorm1d(num_features=8*8*64)

        self.conv_block1 = conv2d_block([64, 64, 64, 64])
        self.upsampling1 = nn.Upsample(scale_factor=2, mode='nearest') # 16x16
        self.convb1_b2 = nn.Conv2d(in_channels=64, out_channels=128, kernel_size=3, stride=1, padding='same')
        self.bn_b1_b2 = nn.BatchNorm2d(num_features=128)

        self.conv_block2 = conv2d_block([128, 128, 128, 128])
        self.upsampling2 = nn.Upsample(scale_factor=2, mode='nearest') # 32x32
        self.convb2_b3 = nn.Conv2d(in_channels=128, out_channels=128, kernel_size=3, stride=1, padding='same')
        self.bn_b2_b3 = nn.BatchNorm2d(num_features=128)

        self.conv_block3 = conv2d_block([128, 128, 128, 128])
        self.upsampling3 = nn.Upsample(scale_factor=2, mode='nearest') # 64x64
        self.convb3_b4 = nn.Conv2d(in_channels=128, out_channels=64, kernel_size=3, stride=1, padding='same')
        self.bn_b3_b4 = nn.BatchNorm2d(num_features=64)

        self.conv_block4 = conv2d_block([64, 64, 64, 64])

        self.conv_output = nn.Conv2d(in_channels=64, out_channels=1, kernel_size=3, stride=1, padding=1)

    def forward(self, spec, code):
        spec = spec.view(-1, self.spec_size * 3)
        x = torch.cat((spec, code), dim=1)

        x = self.fc_input(x)
        x = self.bn_input(x)
        x = F.leaky_relu(x, negative_slope=0.01)

        x = x.view(-1, 64, 8, 8)

        x = self.conv_block1(x)
        x = self.upsampling1(x)
        x = self.convb1_b2(x)
        x = self.bn_b1_b2(x)
        x = F.leaky_relu(x, negative_slope=0.01)

        x = self.conv_block2(x)
        x = self.upsampling2(x)
        x = self.convb2_b3(x)
        x = self.bn_b2_b3(x)
        x = F.leaky_relu(x, negative_slope=0.01)

        x = self.conv_block3(x)
        x = self.upsampling3(x)
        x = self.convb3_b4(x)
        x = self.bn_b3_b4(x)
        x = F.leaky_relu(x, negative_slope=0.01)

        x = self.conv_block4(x)

        out_design = self.conv_output(x)

        return out_design

