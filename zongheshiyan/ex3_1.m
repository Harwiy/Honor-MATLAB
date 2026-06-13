%% 谐波分析的吉他音色合成
clear; clc;

% 1. 定义音名频率 (保持 F 调)
f_1 = 349.23; f_2 = 392; f_5 = 523.25; f_6 = 587.33;
f_6_low = f_6 / 2;

fs = 8000;
t_beat = 0.5;

t = @(beats) 0 : 1/fs : beats*t_beat - 1/fs;

shape = @(beats) (t(beats)/max(t(beats))).^0.1 .* exp(-4 * t(beats)/max(t(beats)));

% 吉他谐波系数
music_with_harmonics = @(f, beats) ( ...
    1.0 * sin(2 * pi * f * t(beats)) + ... % 基音
    1.4572 * sin(2 * pi * 2 * f * t(beats)) + ... % 二次谐波
    1.0999 * sin(2 * pi * 3 * f * t(beats)) + ... % 三次谐波
    0.0523 * sin(2 * pi * 4 * f * t(beats))   ... % 四次谐波
    ) .* shape(beats);




% 合成音乐
music_all = [music_with_harmonics(f_5, 1), music_with_harmonics(f_5, 0.5),music_with_harmonics(f_6, 0.5), ...
             music_with_harmonics(f_2, 2), ...
             music_with_harmonics(f_1, 1), music_with_harmonics(f_1, 0.5),music_with_harmonics(f_6_low, 0.5), ...
             music_with_harmonics(f_2, 2)];


disp('播放【基于傅里叶变换】合成的音乐...');
sound(music_all, fs);

music_safe = music_all / max(abs(music_all));
filename = '3-1.wav'; 

% 写入音频文件，使用归一化后的安全数据
audiowrite(filename, music_safe, fs);


disp(['音频已成功保存为: ', filename]);