clear; clc; close all;

%% 原始连续信号
t = linspace(0, 2*pi, 1000); 
y = sin(t); 

N_values = [9, 15]; % 两种量化级数

figure('Name', '实验3：均匀量化分析', 'Position', [100, 100, 1000, 600]);

%% 循环处理量化级数
for i = 1:length(N_values)
    N = N_values(i);
    
    % 将 [-1, 1] 均匀切分成 N 个标准的输出电压值
    codebook = linspace(-1, 1, N); 
    
    % 确定判决边界：边界必须严格位于两个相邻输出电平的正中间
    % partition 的长度必然是 N-1
    partition = (codebook(1:end-1) + codebook(2:end)) / 2; 
    
    % quantiz 函数根据 partition 边界，把 y 分配到对应的 codebook 电平上
    % y_q 是量化后输出的信号
    [index, y_q] = quantiz(y, partition, codebook);
    
    % 误差 = 原始信号 - 量化后的信号
    error = y - y_q;
    
    % 计算均方误差 (MSE)
    mse = mean(error.^2); 
    
    %% 绘制
    subplot(2, 2, i);
    plot(t, y, 'k--', 'LineWidth', 1.5); hold on;
    plot(t, y_q, 'b-', 'LineWidth', 2);
    title(['原始信号 vs 量化信号 (N = ', num2str(N), ')']);
    xlabel('时间 t'); ylabel('幅度');
    legend('原始连续信号', '量化阶梯信号', 'Location', 'northeast');
    grid on;
    
    subplot(2, 2, i+2);
    plot(t, error, 'r-', 'LineWidth', 1.2);
    title(['量化误差 e(t)  [均方误差 MSE = ', num2str(mse, '%.4f'), ']']);
    xlabel('时间 t'); ylabel('误差幅度');
    
    ylim([-0.15, 0.15]); 
    grid on;
end