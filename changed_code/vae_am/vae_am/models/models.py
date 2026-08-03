from __future__ import print_function
import torch
import torch.nn as nn
import torch.nn.functional as F
import math


class conv2d_block(nn.Module):
    def __init__(self, channels): # output has the same dimension
        super(conv2d_block, self).__init__()
        self.conv1 = nn.Conv2d(in_channels=channels[0], out_channels=channels[1], kernel_size=3, stride=1, padding=0)
        self.conv2 = nn.Conv2d(in_channels=channels[1], out_channels=channels[2], kernel_size=3, stride=1, padding=1)
        self.conv3 = nn.Conv2d(in_channels=channels[2], out_channels=channels[3], kernel_size=3, stride=1, padding=0)

        self.bn1 = nn.BatchNorm2d(num_features=channels[1])
        self.bn2 = nn.BatchNorm2d(num_features=channels[2])
        self.bn3 = nn.BatchNorm2d(num_features=channels[3])

    def forward(self, x):
        x = self.conv1(x)
        x = self.bn1(x)
        x =  F.leaky_relu(x, negative_slope=0.01)
        x = self.conv2(x)
        x = self.bn2(x)
        x =  F.leaky_relu(x, negative_slope=0.01)
        x = self.conv3(x)
        x = self.bn3(x)
        out =  F.leaky_relu(x, negative_slope=0.01)
        return out

class basic_net(nn.Module):
    def __init__(self, spec_size):
        super(basic_net, self).__init__()

        self.spec_size = spec_size

        self.conv_input = nn.Conv2d(in_channels=1, out_channels=32, kernel_size=3, stride=1, padding=1)
        self.bn_input = nn.BatchNorm2d(num_features=32)

        self.conv_block1 = conv2d_block([32, 32, 32, 64])
        self.pooling1 = nn.MaxPool2d(kernel_size=2)
        self.conv_block2 = conv2d_block([64, 64, 64, 128])
        self.pooling2 = nn.MaxPool2d(kernel_size=2)
        self.conv_block3 = conv2d_block([128, 128, 128, 256])
        self.pooling3 = nn.MaxPool2d(kernel_size=2)
        self.conv_block4 = conv2d_block([256, 256, 256, 512])

        self.avg_pool_out = nn.AvgPool2d(kernel_size=8)
        self.fc = nn.Linear(512, self.spec_size*3)

    def forward(self, x):
        x = self.conv_input(x)
        x = self.bn_input(x)
        x = F.leaky_relu(x, negative_slope=0.01)

        x = self.conv_block1(x)
        x = self.pooling1(x)
        x = self.conv_block2(x)
        x = self.pooling2(x)
        x = self.conv_block3(x)
        x = self.pooling3(x)
        x = self.conv_block4(x)
        x = self.avg_pool_out(x)

        x = x.view(-1, 512) # remove excessive dimensions
        x = self.fc(x)

        out = x.view(-1, self.spec_size, 3)

        return out

