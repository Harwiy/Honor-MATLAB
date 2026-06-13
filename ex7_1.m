clear; clc; close all;
%%% 实验一

%% 采样点
N = 5000; % 将时域t分成N段采样 (取大一点使波形平滑)
K = 1000; % 将频域w分成K段采样
t1 = -45; t2 = 45;
w1 = -2*pi; w2 = 2*pi;

t = linspace(t1, t2, N+1);
w = linspace(w1, w2, K);
dw = (w2 - w1) / (K - 1); % 频域积分步长


figure('Name', '实验1：采样对频谱的影响', 'Position', [100, 50, 1200, 800]);

%% 第一问
% 构造频域三角波 G(jw)
Gw = zeros(size(w));
idx = abs(w) <= 1; 
Gw(idx) = 1 - abs(w(idx));

% 通过矩阵乘法计算傅里叶逆变换
B = exp(1j * t' * w); 
gt = real(B * Gw' * dw / (2*pi));

% 绘图
subplot(3, 2, 1);
plot(w, Gw, 'LineWidth', 2);
title('1. 原始连续频谱 G(j\omega)'); xlabel('\omega'); ylabel('G(j\omega)'); 
xlim([-2*pi, 2*pi]); ylim([0, 1.2]); grid on;

subplot(3, 2, 2);
plot(t, gt, 'LineWidth', 2);
title('1. 原始连续时域波形 g(t) (sinc^2形状)'); xlabel('t'); ylabel('g(t)'); 
xlim([-45, 45]); grid on;


%% 第2问：间隔 T=2 采样 绘制采样后波形及频谱


T = 2;
ts = t1:T:t2; % 采样时间序列

% 提取采样点的值
Bs = exp(1j * ts' * w);
gs = real(Bs * Gw' * dw / (2*pi));

% 计算离散采样信号的频谱 
As = exp(-1j * w' * ts);
Gsw = real(As * gs);

% 绘图
subplot(3, 2, 4);
stem(ts, gs, 'filled', 'LineWidth', 1.2, 'MarkerSize', 4);
title('2. 采样后的离散时域波形 (T=2)'); xlabel('t'); ylabel('g(nT)'); 
xlim([-45, 45]); grid on;

subplot(3, 2, 3);
plot(w, Gsw, 'LineWidth', 2, 'Color', '#D95319');
title('2. 采样后的频谱 G_s(j\omega) (发生周期延拓)'); xlabel('\omega'); ylabel('G_s(j\omega)'); 
xlim([-2*pi, 2*pi]); grid on;

%% 第3问：三角频谱周期延拓及对应的时域

%  构造延拓频谱
Gw_ext = zeros(size(w));
for k = -5:5
    % 每次平移 k*2
    w_shifted = w - k*2;
    Gw_shift = zeros(size(w));
    idx_shift = abs(w_shifted) <= 1;
    Gw_shift(idx_shift) = 1 - abs(w_shifted(idx_shift));
    
    Gw_ext = Gw_ext + Gw_shift; % 叠加到总频谱中
end

% 计算延拓频谱的傅里叶逆变换
gt_ext = real(B * Gw_ext' * dw / (2*pi));

% 绘图
subplot(3, 2, 5);
plot(w, Gw_ext, 'LineWidth', 2, 'Color', '#77AC30');
title('3. 频域延拓后的频谱 (周期=2)'); xlabel('\omega'); ylabel('G_{ext}(j\omega)'); 
xlim([-2*pi, 2*pi]); ylim([0, 1.2]); grid on;

subplot(3, 2, 6);
plot(t, gt_ext, 'LineWidth', 2, 'Color', '#77AC30'); hold on;
plot(t, gt, 'k--', 'LineWidth', 1); % 虚线是上一问的原信号做包络对比
title('3. 频域延拓后对应的时域信号 (发生时域离散化)'); xlabel('t'); ylabel('g_{ext}(t)');
legend('延拓后时域信号', '原始时域包络'); 
xlim([-15, 15]); % 缩小X轴范围以便看清细节
grid on;