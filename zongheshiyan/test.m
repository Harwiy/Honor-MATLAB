%% (2) 计算基频与谐波归一化系数
clear; clc; close all;
load('guitar.mat');
fs = 8000;
x = wave2proc(:); 
N = length(x);

% 1. 调用自定义 Fourier 函数
ak = Fourier(x, N); % 注意：原函数使用的是 real()，建议为了准确度在函数内保留复数
ak_shift = fftshift(ak);

% 2. 构建频率轴
k_shift = (-(N-1)/2 : (N-1)/2)'; 
f_shift = k_shift * (fs / N); 

% 3. 寻找基频 f_base (300-350Hz 范围)
search_idx = find(f_shift > 300 & f_shift < 350);
[max_val, max_idx] = max(abs(ak_shift(search_idx)));
f_base = f_shift(search_idx(max_idx));
amp_base = max_val; % 基波幅度 A0

% 4. 【新增功能】计算前 4 次谐波归一化系数
num_harmonics = 4;
harmonic_coeffs = zeros(1, num_harmonics);
fprintf('\n---------- 谐波分析结果 ----------\n');

for h = 1:num_harmonics
    target_f = f_base * h;
    % 在理论频率附近 +/- 10Hz 范围内搜索真实峰值
    h_idx = find(f_shift > target_f - 10 & f_shift < target_f + 10);
    
    if ~isempty(h_idx)
        [amp_h, ~] = max(abs(ak_shift(h_idx)));
        % 计算归一化系数 C_h = Ah / A0
        harmonic_coeffs(h) = amp_h / amp_base;
        fprintf('谐波 %d (约 %.1f Hz): 归一化系数 = %.4f\n', h, target_f, harmonic_coeffs(h));
    else
        fprintf('未找到第 %d 次谐波分量。\n', h);
    end
end
fprintf('----------------------------------\n');

% 5. 可视化
figure; 
stem(f_shift, abs(ak_shift), 'r', 'filled', 'MarkerSize', 3);
xlim([0, 2000]); % 重点观察前几次谐波
xlabel('f (Hz)'); ylabel('|ak|');
title('吉他信号频谱及谐波分析');
grid on; hold on;

% 标记基频
plot(f_base, amp_base, 'bo', 'MarkerSize', 10, 'LineWidth', 2);
text(f_base+50, amp_base, ['基频 \approx ', num2str(round(f_base)), ' Hz'], 'Color', 'b');

% 6. 底层 Fourier 函数 (保持不变)
function ak = Fourier(x,N)
    k = (0:N-1)';
    n = (0:N-1);
    w0 = 2*pi/N;
    W = exp(-1j*k*n*w0);
    % 为了计算归一化系数，建议保留复数结果，绘图时再取 abs()
    % 如果必须遵循实验要求只取实部，请确保信号相位影响较小
    ak = W*x/N; 
end









shape = @(beats) exp(-4 * t(beats) / (beats*t_beat)) .* min(1, t(beats)*50);