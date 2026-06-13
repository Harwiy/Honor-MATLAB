
clear; clc;

%  载入 2-3 提取的吉他真实特征

disp('正在载入 guitar_features.mat (真实吉他音色指纹)...');
load('guitar_features.mat'); 

% 过滤掉可能存在的静音片段 (f0为0的行)，求全曲谐波的平均值
valid_weights = weights_matrix(f0_array > 0, :);
avg_weights = mean(valid_weights, 1);

fprintf('提取到的标准谐波比例 (A1~A5) 为: [%.4f, %.4f, %.4f, %.4f, %.4f]\n\n', avg_weights);


f_1 = 349.23; f_2 = 392; f_5 = 523.25; f_6 = 587.33;
f_6_low = f_6 / 2;

fs = 8000;
t_beat = 0.5;

% 时间轴函数
t = @(beats) 0 : 1/fs : beats*t_beat - 1/fs;

% ADSR 包络形状函数 (控制拨弦和衰减听感)
shape = @(beats)(1 - exp(-80 * t(beats))) .* exp(-3 * t(beats)) .* (1 - exp(-50 * (beats*t_beat - t(beats))));

music_with_harmonics = @(f, beats) ( ...
    avg_weights(1) * sin(2 * pi * 1 * f * t(beats)) + ... % 基音 
    avg_weights(2) * sin(2 * pi * 2 * f * t(beats)) + ... % 二次谐波 
    avg_weights(3) * sin(2 * pi * 3 * f * t(beats)) + ... % 三次谐波 
    avg_weights(4) * sin(2 * pi * 4 * f * t(beats)) + ... % 四次谐波 
    avg_weights(5) * sin(2 * pi * 5 * f * t(beats))   ... % 五次谐波 
    ) .* shape(beats);


% 简谱：5 5 6 2 | 1 1 6_low 2
music_all = [music_with_harmonics(f_5, 1), music_with_harmonics(f_5, 0.5), music_with_harmonics(f_6, 0.5), ...
             music_with_harmonics(f_2, 2), ...
             music_with_harmonics(f_1, 1), music_with_harmonics(f_1, 0.5), music_with_harmonics(f_6_low, 0.5), ...
             music_with_harmonics(f_2, 2)];

% 播放
disp('正在播放【基于 fmt.wav 真实特征】合成的音乐...');
sound(music_all, fs);



%% 画出合成音乐的局部时域波形
figure('Name', 'ex3_2 合成音乐时域波形', 'Color', 'w');
t_all = (0:length(music_all)-1) / fs; % 计算整首曲子的时间轴

% 为了看清包络细节，我们只画出前 4 秒的波形
plot(t_all, music_all, 'b', 'LineWidth', 1);
title('基于真实特征平均值与高级物理包络合成的时域波形', 'FontSize', 12);
xlabel('时间 (秒)');
ylabel('幅度');
xlim([0, 4]); % 限制横坐标只显示前 4 秒
grid on;

music_safe = music_all / max(abs(music_all));
filename = '33.wav'; 

% 写入音频文件，使用归一化后的安全数据
audiowrite(filename, music_safe, fs);


disp(['音频已成功保存为: ', filename]);