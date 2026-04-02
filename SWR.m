% 驻波比 (SWR) 动态可视化 MATLAB 脚本
% 运行此脚本将展示入射波、反射波和总波形在不同 SWR 下的叠加动画
clear; clc; close all;

% --- 1. 基本物理参数 ---
f = 1e9;               % 频率 1 GHz
c = 3e8;               % 光速 (电磁波波速)
lambda = c/f;          % 波长
w = 2*pi*f;            % 角频率
k = 2*pi/lambda;       % 波数

x = linspace(0, 3*lambda, 500); % 观察传输线的长度设为 3 个波长
t = linspace(0, 5/f, 200);      % 模拟 5 个周期的动画时间

% --- 2. 定义三种驻波比场景 ---
% SWR = (1 + |Gamma|) / (1 - |Gamma|)
SWR_cases = [1, 3, 100]; % 100 用来近似代表无穷大 (全反射)
% 计算对应的反射系数 Gamma
Gamma_cases = (SWR_cases - 1) ./ (SWR_cases + 1); 

titles = {
    '1. SWR = 1 (理想匹配：无反射，纯行波向前传)', 
    '2. SWR = 3 (阻抗不匹配：部分反射，形成起伏的包络)', 
    '3. SWR = \infty (全反射：原地上下振动，波不再向前传播)'
};

% --- 3. 初始化绘图窗口 ---
fig = figure('Name', '驻波理论可视化', 'Position', [100, 100, 900, 800]);

% --- 4. 动画循环 ---
for i = 1:length(t)
    if ~ishghandle(fig) % 如果用户中途关闭了窗口，则停止循环
        break; 
    end
    
    for j = 1:3
        subplot(3, 1, j);
        
        Gamma = Gamma_cases(j);
        
        % 计算波的瞬时电压
        V_inc = cos(w*t(i) - k*x);           % 入射波 (向右传播)
        V_ref = Gamma * cos(w*t(i) + k*x);   % 反射波 (向左传播)
        V_tot = V_inc + V_ref;               % 传输线上实际的【总电压波形】
        
        % 理论包络线 (电压最大值和最小值)
        V_max_env = 1 + Gamma;
        V_min_env = 1 - Gamma;
        
        % --- 绘制波形 ---
        plot(x/lambda, V_inc, '--b', 'LineWidth', 1.5); hold on; % 蓝色虚线：入射波
        if Gamma > 0
            plot(x/lambda, V_ref, '--r', 'LineWidth', 1.5);      % 红色虚线：反射波
        end
        plot(x/lambda, V_tot, '-k', 'LineWidth', 3);             % 黑色实线：总波形
        
        % --- 绘制驻波的包络线 (绿色为最大值，洋红色为最小值) ---
        yline(V_max_env, ':g', 'LineWidth', 2);
        yline(-V_max_env, ':g', 'LineWidth', 2);
        if Gamma > 0
            yline(V_min_env, ':m', 'LineWidth', 2);
            yline(-V_min_env, ':m', 'LineWidth', 2);
        end
        hold off;
        
        % --- 图表格式化 ---
        ylim([-2.5 2.5]);
        xlim([0 3]);
        title(titles{j}, 'FontSize', 12, 'FontWeight', 'bold');
        xlabel('传输距离 (单位：波长 \lambda)');
        ylabel('电压幅度');
        grid on;
        
        % 仅在第一个子图添加图例
        if j == 1
            legend('入射波 (向右)', '反射波 (向左)', '实际总波形', '电压最大值包络线', ...
                   'Location', 'northeastoutside', 'FontSize', 10);
        end
    end
    drawnow; % 刷新画面，产生动画效果
end