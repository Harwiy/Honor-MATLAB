clear; clc; close all;

%% 原始指数信号
t = linspace(-4, 4, 1000); 
y = exp(t); 

V = max(abs(y)); 

%% 实验参数
N = 16;  % 量化级数
A = 56;  % A率压缩参数

figure('Name', '实验4：均匀量化与非均匀量化(A率)对比', 'Position', [100, 100, 1200, 700]);

%% 第一步：直接进行均匀量化
% 计算边界
min_y = min(y);
max_y = max(y);
codebook_uni = linspace(min_y, max_y, N);
partition_uni = (codebook_uni(1:end-1) + codebook_uni(2:end)) / 2;

% 均匀量化
[~, y_uni_q] = quantiz(y, partition_uni, codebook_uni);

% 计算均匀量化误差
error_uni = y - y_uni_q;
mse_uni = mean(error_uni.^2); % 均方误差

%% 第二步：非均匀量化 (A率压缩 -> 均匀量化 -> A率扩张)

%  A率压缩 (提升小信号幅度)
y_comp = compand(y, A, V, 'A/compressor');

%  对压缩后的信号进行均匀量化
min_comp = min(y_comp);
max_comp = max(y_comp);
codebook_comp = linspace(min_comp, max_comp, N);
partition_comp = (codebook_comp(1:end-1) + codebook_comp(2:end)) / 2;

[~, y_comp_q] = quantiz(y_comp, partition_comp, codebook_comp);

% 还原原始幅度比例
y_nonuni_q = compand(y_comp_q, A, V, 'A/expander');

% 计算非均匀量化误差
error_nonuni = y - y_nonuni_q;
mse_nonuni = mean(error_nonuni.^2);

%% 绘图对比展示
% 均匀
subplot(2, 2, 1);
plot(t, y, 'k--', 'LineWidth', 1.5); hold on;
plot(t, y_uni_q, 'b-', 'LineWidth', 1.5);
title('1. 均匀量化 (N=16)');
xlabel('时间 t'); ylabel('幅度');
legend('原始信号 y=exp(t)', '均匀量化信号', 'Location', 'northwest');
grid on;

subplot(2, 2, 3);
plot(t, error_uni, 'r-', 'LineWidth', 1.2);
title(['均匀量化误差 (MSE = ', num2str(mse_uni, '%.4f'), ')']);
xlabel('时间 t'); ylabel('误差幅度');
grid on;


% 非均匀
subplot(2, 2, 2);
plot(t, y, 'k--', 'LineWidth', 1.5); hold on;
plot(t, y_nonuni_q, 'm-', 'LineWidth', 1.5);
title(['2. 非均匀量化 (A=', num2str(A), ', N=16)']);
xlabel('时间 t'); ylabel('幅度');
legend('原始信号 y=exp(t)', '非均匀量化信号', 'Location', 'northwest');
grid on;

subplot(2, 2, 4);
plot(t, error_nonuni, 'r-', 'LineWidth', 1.2);
title(['非均匀量化误差 (MSE = ', num2str(mse_nonuni, '%.4f'), ')']);
xlabel('时间 t'); ylabel('误差幅度');
grid on;