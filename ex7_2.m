clear; clc; close all;

%% 参数与坐标轴
T = 2;               % 采样间隔
M = 100;             % 每个采样周期T内的细分点数
dt = T / M;          % 时间步长
t1 = -40; t2 = 40;   % 时域范围

% 构造时间轴
ts = t1 : T : t2-T;         
t = t1 : dt : t2-dt;    

% 频域
K = 2000;
w1 = -5*pi; w2 = 5*pi;
w = linspace(w1, w2, K);
dw = (w2 - w1) / (K - 1);

%%  原始信号
% 原始三角形频谱 G(jw)
Gw = zeros(1, K);
idx = abs(w) <= 1;
Gw(idx) = 1 - abs(w(idx));

% 原始连续信号 g(t)
B_ori = exp(1j * t' * w);
gt = real(B_ori * Gw' * dw / (2*pi));

% 提取采样点上的精确值
Bs = exp(1j * ts' * w);
gs = real(Bs * Gw' * dw / (2*pi));

%% 零阶保持采样
g_zoh = kron(gs', ones(1, M)); 

%% 零阶保持信号的频谱 G_zoh
A_zoh = exp(-1j * w' * t);
Gw_zoh = A_zoh * g_zoh' * dt; 

% H_zoh(w) = T * sinc(w*T / 2) * exp(-jwT/2)
% sinc(x) 函数定义为 sin(pi*x)/(pi*x)，所以这里除以 pi
Sinc_Envelope =  abs(sinc(w * T / (2*pi)));


%% 绘图
figure('Name', '实验2：零阶保持采样 (ZOH) 对比分析', 'Position', [100, 50, 1000, 800]);

% 时域波形对比
subplot(2, 1, 1);
plot(t, gt, 'k--', 'LineWidth', 1.5); hold on;
plot(t, g_zoh, 'b-', 'LineWidth', 2);
stem(ts, gs, 'r', 'filled', 'LineWidth', 1.5, 'MarkerSize', 5);
title('时域分析：原始信号与零阶保持波形');
xlabel('时间 t'); ylabel('幅度');
legend('原始连续信号 g(t)', 'ZOH 阶梯信号 g_{zoh}(t)', '理想采样点 g(nT)');
xlim([-20, 20]); 
grid on;

% 频域频谱对比
subplot(2, 1, 2);
% 画原始三角形频谱 
plot(w, abs(Gw), 'k--', 'LineWidth', 1.5); hold on;
% 画ZOH频谱的幅度谱 
plot(w, abs(Gw_zoh), 'b-', 'LineWidth', 2);
% 画出理论的 Sinc 包络线验证
plot(w, Sinc_Envelope, 'r:', 'LineWidth', 2);

title('频域分析：原始信号与零阶保持频谱');
xlabel('角频率 \omega'); ylabel('幅度谱 |G(j\omega)|');
legend('原始频谱 G(j\omega)', 'ZOH 频谱 |G_{zoh}(j\omega)|', 'ZOH 理论 Sinc 包络线');
xlim([-4*pi, 4*pi]);
grid on;