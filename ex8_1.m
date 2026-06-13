clear; clc; close all;

%% 参数与时间轴设置
dt = 0.001;              % 采样时间步长
T0 = 2;                  % 信号持续时间 
t = 0 : dt : T0;         

%% 三种输入信号
%  s1(t)
s1 = ones(1, length(t));

%  s2(t)
% t 在 [0, 1] 时为 1；t 在 (1, 2] 时为 -1
s2 = ones(1, length(t));
s2(t > 1) = -1; 

%  s3(t)
s3 = sin(3 * pi * t.^2);

%% 求自相关
[y1, lags1] = xcorr(s1);
[y2, lags2] = xcorr(s2);
[y3, lags3] = xcorr(s3);

%将 lags 转换为真实的物理时间轴

t_out = lags1 * dt + T0; 

% 幅度归一化
y1 = y1 / max(abs(y1));
y2 = y2 / max(abs(y2));
y3 = y3 / max(abs(y3));

%% 绘图
figure('Name', '三种信号的匹配滤波器输出对比', 'Position', [100, 50, 1000, 900]);

%  s1(t) 
subplot(3, 2, 1);
plot(t, s1, 'b', 'LineWidth', 2);
title('输入信号: 单极性矩形脉冲 s_1(t)');
xlabel('时间 t'); ylabel('幅度');
axis([-1, 5, -1.5, 1.5]); grid on;

subplot(3, 2, 2);
plot(t_out, y1, 'r', 'LineWidth', 2);
xline(T0, 'k--', '最佳抽样时刻 t_0=2', 'LabelVerticalAlignment', 'bottom');
title('匹配滤波输出 y_1(t) ');
xlabel('时间 t'); ylabel('归一化幅度');
axis([-1, 5, -0.2, 1.2]); grid on;

%  s2(t)
subplot(3, 2, 3);
plot(t, s2, 'b', 'LineWidth', 2);
title('输入信号: 双极性矩形脉冲 s_2(t)');
xlabel('时间 t'); ylabel('幅度');
axis([-1, 5, -1.5, 1.5]); grid on;

subplot(3, 2, 4);
plot(t_out, y2, 'r', 'LineWidth', 2);
xline(T0, 'k--', '最佳抽样时刻 t_0=2', 'LabelVerticalAlignment', 'bottom');
title('匹配滤波输出 y_2(t) ');
xlabel('时间 t'); ylabel('归一化幅度');
axis([-1, 5, -1.2, 1.2]); grid on;

%  s3(t)
subplot(3, 2, 5);
plot(t, s3, 'b', 'LineWidth', 1.5);
title('输入信号: 线性调频脉冲 s_3(t) = sin(3\pi t^2)');
xlabel('时间 t'); ylabel('幅度');
axis([-1, 5, -1.5, 1.5]); grid on;

subplot(3, 2, 6);
plot(t_out, y3, 'r', 'LineWidth', 1.5);
xline(T0, 'k--', '最佳抽样时刻 t_0=2', 'LabelVerticalAlignment', 'bottom');
title('匹配滤波输出 y_3(t)');
xlabel('时间 t'); ylabel('归一化幅度');
axis([-1, 5, -0.5, 1.2]); grid on;