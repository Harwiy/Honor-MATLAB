clear; clc; close all;

%% --- 1. 基础参数设置 ---
fs = 100;              % 采样频率 (Hz)
t_lim = 50;            % 仿真时长 (s)
t = 0 : 1/fs : t_lim - 1/fs;
dt = 1/fs;

%% --- 任务 1：输入信号分析 ---
% 正弦信号 x(t) = sin(t)
x_sine = sin(t); 

% 生成单边 PSD 为 2 的高斯白噪声
% 功率 P = PSD * (fs/2) = 2 * (fs/2) = fs
noise = sqrt(fs) * randn(size(t)); 

x_in = x_sine + noise;

figure('Name', '任务1：输入信号分析');
subplot(2,1,1);
plot(t, x_in); xlim([0, 5]); % 观察前5秒
title('输入信号 x(t) 时域波形'); xlabel('时间 (s)'); ylabel('幅值');

subplot(2,1,2);
[pxx_in, f_in] = periodogram(x_in, [], length(x_in), fs);
plot(f_in, pxx_in);
title('输入信号功率谱 (理论底噪高度=2)'); xlabel('频率 (Hz)'); ylabel('PSD');
grid on;

%% --- 任务 2：系统特性分析 ---
% 对于 H(s) = 10 / (s + 10)
% 解析冲激响应: h(t) = 10 * exp(-10*t)
h_t = 10 * exp(-10 * t); 

% 解析幅频特性: |H(jw)| = 10 / sqrt(10^2 + w^2)
w = 2 * pi * f_in; % 角频率
H_mag = 10 ./ sqrt(10^2 + w.^2);

figure('Name', '任务2：系统特性');
subplot(2,1,1);
plot(t, h_t, 'LineWidth', 1.5); xlim([0, 1]); % 衰减很快，看前1秒即可
title('系统的单位冲激响应 h(t) (解析法)'); xlabel('时间 (s)'); ylabel('h(t)');
grid on;

subplot(2,1,2);
plot(f_in, H_mag, 'LineWidth', 1.5);
title('系统的幅频特性 |H(j\omega)|'); xlabel('频率 (Hz)'); ylabel('幅度响应');
grid on;

%% --- 任务 3：输出信号分析 ---
% 利用时域卷积计算输出: y(t) = x(t) * h(t)
% 注意：必须要乘以 dt 还原连续积分的含义
y_out_full = conv(x_in, h_t) * dt;
y_out = y_out_full(1:length(t)); % 截取对齐

figure('Name', '任务3：输出信号分析');
subplot(2,1,1);
plot(t, y_out, 'r'); xlim([0, 5]);
title('输出信号 y(t) 时域波形'); xlabel('时间 (s)'); ylabel('y(t)');

subplot(2,1,2);
[pxx_out, f_out] = periodogram(y_out, [], length(y_out), fs);
plot(f_out, pxx_out, 'r');
title('输出信号功率谱'); xlabel('频率 (Hz)'); ylabel('PSD');
grid on;