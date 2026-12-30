clear all; close all; clc;

% 60channels
% load EEG channels location
load('channels60.mat');
% 数据
% 返回行向量，其中包含从 1 到 n 没有重复元素的整数随机排列
value = randperm(60);
% topoplot
figure
topoplot(value,channels60.chanlocs,'style','map','electrodes','labels','chaninfo',channels60.chaninfo);
caxis([1,60]);
colorbar
colormap jet