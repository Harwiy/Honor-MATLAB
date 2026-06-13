
%%
t_lim = 50;        %% 延续时间
fs = 100;      %% 采样率 (Hz)
t = 0:1/fs:t_lim-1/fs;

x_sine = sin(t);
noise_psd = 2;
noise_power = noise_psd * fs/2;
noise = sqrt(noise_power) * randn(size(t));
x_blend = x_sine +noise;



figure('Name', "输入信号的时域波形及功率谱",'Position',[100,100,800,600]);
subplot(2,1,1);
plot(t,x_blend,'LineWidth',1); 
xlabel('t (s)');xlim([0, 5]);
ylabel('x(t)');
grid on;

subplot(2,1,2);
[pxx, f_psd] = periodogram(x_blend, [], [], fs);
plot(f_psd, pxx, 'LineWidth', 1);
xlabel('频率 f (Hz)'); 
ylabel('功率谱密度 Px(f)');
title('输入信号的功率谱');
grid on;

%%系统的单位响应波形及频谱
w_lim = (fs/2)*2*pi;
N_w = length(t);      % 频率采样点数与时间点数一致，保证分辨率
w = linspace(-w_lim, w_lim, N_w);
delta_w = w(2) - w(1);
B = exp(1j*t'*w);

f = w / (2*pi);  


Hw = 10 ./ (10 + 1j*w).';
Ht = real(B*Hw*delta_w/(2*pi));


figure('Name', "系统的单位响应波形及频谱",'Position',[200,200,800,600]);
subplot(2,1,1);
plot(t, Ht, 'LineWidth', 1.5); 
xlim([-1, 2]); % 衰减很快，限制x轴范围
xlabel('时间 t (s)');
ylabel('h(t)');
title('系统的单位冲激响应波形');
grid on;

subplot(2,1,2);
      
plot(f, abs(Hw), 'LineWidth', 1.5); 
xlabel('频率 f (Hz)');
ylabel('|H(f)|');
title('系统的频谱 (幅频特性)');
grid on;

%%输出信号的时域波形和功率谱


dt = 1/fs; 
h_t = 10 * exp(-10 * t); 

% 计算离散卷积
y_conv = conv(x_blend, h_t) * dt; 

% 截取有效的前 N 个点对齐原来的时间向量 t
y_out = y_conv(1:length(t)); 

% 画输出波形
figure('Name', "输出信号的时域波形及功率谱", 'Position', [300, 300, 800, 600]);
subplot(2,1,1);
plot(t, y_out, 'LineWidth', 1); 
xlabel('时间 t (s)');
ylabel('y(t)');
title('输出信号的时域波形 (使用时域卷积法计算)');
grid on;

% 2. 法2：利用 periodogram 直接估计输出信号 y_out 的功率谱
[pyy, f_out] = periodogram(y_out, [], [], fs);

subplot(2,1,2);
plot(f_out, pyy, 'r', 'LineWidth', 1); 

xlabel('频率 f (Hz)');
ylabel('功率谱密度');
title('输出信号的功率谱');
grid on;