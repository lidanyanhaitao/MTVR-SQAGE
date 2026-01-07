% This is a model test example
%%%%We mainly used the model published by 
%%%%Xue in 2023 in the Geophysical Journal International for comparison.
%%%%We made improvements based on Xue's method and introduced multi-scale TV regularization.
clear all;clc
%%%%%%%%%%%%%%%%%%%%%%%  model test    reservior thickness=15m
load('vmodel.mat');
figure;
imagesc(v')
xlabel('Depth(m)');
ylabel('Depth(m)');
title('Geological model with reservior thickness 15 m');
%%%%%%%%%%%%%%%%%%%%%  Import data and sampling frequency

%%%%%%%%%%模型%%%%%%%%%%%
% f2=fopen('Model_V7.dat','rb');
% Vel=fread(f2,[256,256],'float32');
% 1
% f1=fopen('migration7.dat','rb');
% seis1=fread(f1,[256,256],'float32');
% B =1*randn(256,256);
% seis1=seis1+B;
% seis=seis1';
%%%%%xue model%%%
load('seis.mat');

%%%%%%%%%%%%%%%%%%%%%  Import data and sampling frequency
% load('migration2.dat');% seismic section for the geological model
fs=1000;
h=0.048;%%普郎克常数
factor=0.01;%%时频参数
a=0.85;b=0.15;%%正则化参数
sigma=2.5;ap=1.85;%%各向异性高斯平滑参数
tv_params_default.scales = 3;
tv_params_default.alphas = [0.02, 0.1, 0.16];
tv_params_default.weight_strategy = 'gradient';

[out1, ~,~,~,~] = quanattenver_gj(seis, h, factor, a, b, sigma, ap, ...
    'UseTV', true, ...
    'TV_multi_scale', true, ...
    'TV_params', tv_params_default, ...
    'Verbose', false, ...
    'ReturnPFInfo', true);

[out]=quanattenver_ys(seis,h);

figure;
imagesc(seis');
xlabel('Trace');
ylabel('Time(ms)');
title('seismic section for the geological model');



Iout1 = anisotropic_gaussian_smooth(out1, 1.2, 1.5);
Iout2 = anisotropic_gaussian_smooth(out, 1.2, 1.5);
quanatt1=(Iout1-min(min(Iout1)))./(max(max(Iout1))-min(min(Iout1)));
quanatt2=(Iout2-min(min(Iout2)))./(max(max(Iout2))-min(min(Iout2)));
% figure(),imagesc(out1');
% figure(),imagesc(out11');
% figure(),imagesc(Iout1');

figure;
imagesc(quanatt1');
xlabel('Trace');
ylabel('Time(ms)');
title('seismic attenuaton gradient estimation section');

figure;
imagesc(quanatt2');
xlabel('Trace');
ylabel('Time(ms)');
title('seismic attenuaton gradient estimation section');

%%%%%%%%%%%%%%%%%% add noise  h smaller, f greater
% nseis=awgn(seis,10,'measured');
h1=0.04;%%普郎克常数
load('nseisSNR10.mat');
[out2, ~,~,~,~] = quanattenver_gj(nseis, h1, factor, a, b, sigma, ap, ...
    'UseTV', true, ...
    'TV_multi_scale', true, ...
    'TV_params', tv_params_default, ...
    'Verbose', false, ...
    'ReturnPFInfo', true);

[out3]=quanattenver_ys(nseis,h1);
Iout3 = anisotropic_gaussian_smooth(out2, 1.2, 1.5);
Iout4 = anisotropic_gaussian_smooth(out3, 1.2, 1.5);
quanatt3=(Iout3-min(min(Iout3)))./(max(max(Iout3))-min(min(Iout3)));
quanatt4=(Iout4-min(min(Iout4)))./(max(max(Iout4))-min(min(Iout4)));


% sigma1=2.5;  %%%%%高斯平滑
% gauss_filter=fspecial('gaussian',2.5,sigma1);   
% Iout2=imfilter(out2,gauss_filter);
% Iout2 = anisotropic_gaussian_smooth(out2, sigma, ap);
% quanatt2=(Iout2-min(min(Iout2)))./(max(max(Iout2))-min(min(Iout2)));

figure;
imagesc(quanatt3');
xlabel('Trace');
ylabel('Time(ms)');
title('seismic attenuaton gradient estimation section');

figure;
imagesc(quanatt4');
xlabel('Trace');
ylabel('Time(ms)');
title('seismic attenuaton gradient estimation section');

