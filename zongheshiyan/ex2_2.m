%% (2) 用傅里叶变换找出信号的基频与谐波
clear; clc; close all;
load('guitar.mat');
fs = 8000;
x = wave2proc(:); 
N = length(x);       % 信号总长度 N

ak = Fourier(x, N);
ak_shift = fftshift(ak);
k_shift = (-(N-1)/2 : (N-1)/2)'; 
f_shift = k_shift * (fs / N); 


% 找到所有正频率 (f >= 0) 的索引
pos_idx = find(f_shift >= 0);
f_pos = f_shift(pos_idx);

ak_pos = abs(ak_shift(pos_idx));

% 正频率部分幅度乘 2 (直流分量 f=0 保持不变)
ak_pos(f_pos > 0) = 2 * ak_pos(f_pos > 0);

% 在小范围内寻找最高峰
search_idx = find(f_pos > 100 & f_pos < 400);
[max_val, max_idx] = max(ak_pos(search_idx));
f_base = f_pos(search_idx(max_idx));
amp_base = max_val;

figure; 
stem(f_pos, ak_pos, 'r', 'filled', 'LineWidth', 1);
xlim([0, 2000]); 
xlabel('频率 f (Hz)');
ylabel('单边谱幅度 |ak|');
title(['吉他信号单边幅度谱 (基频 \approx ', num2str(round(f_base)), ' Hz)']);
grid on; hold on;

plot(f_base, amp_base, 'bo', 'MarkerSize', 10, 'LineWidth', 2);
text(f_base + 50, amp_base, ['基频 f_0 = ', num2str(round(f_base)), ' Hz'], 'Color', 'b');
hold off;

fprintf('找到的基频是: %.2f Hz\n', f_base);




hold on;
text(f_base + 80, amp_base, '','Color', 'k', 'FontSize', 11);

num_harmonics = 5; % 提取到第 5 次谐波
harmonic_coeffs = zeros(1, num_harmonics);
harmonic_coeffs(1) = 1.0000; 

% 循环寻找第 2 到第 5 次谐波
for h = 2:num_harmonics
    target_f = f_base * h;
    
    % 在理论频率附近 +/- 20 Hz 范围内寻找真实的局部最高峰
    search_range = find(f_pos > target_f - 20 & f_pos < target_f + 20);
    
    if ~isempty(search_range)
        [amp_h, max_idx_h] = max(ak_pos(search_range));
        real_f = f_pos(search_range(max_idx_h)); % 找到的真实峰值频率
        
        % 计算归一化系数 (当前谐波幅度 / 基波幅度)
        coeff = amp_h / amp_base;
        harmonic_coeffs(h) = coeff;
        
        fprintf('%d 次谐波 (约 %.1f Hz): 幅度 = %.4f, 归一化系数 = %.4f\n', h, real_f, amp_h, coeff);
        
        % 在频谱图上用红色圆圈标记该谐波，并标上 A2, A3...
        plot(real_f, amp_h, 'ro', 'MarkerSize', 8, 'LineWidth', 2);
        text(real_f + 40, amp_h, ['A', num2str(h)], 'Color', 'k', 'FontSize', 11);
    else
        fprintf('未找到 %d 次谐波分量。\n', h);
    end
end
disp('----------------------------------');
hold off;


%  Fourier 函数 
function ak = Fourier(x,N)
    k = (0:N-1)';
    n = (0:N-1);
    w0 = 2*pi/N;
    W = exp(-1j*k*n*w0);
    ak = W*x/N;  
end