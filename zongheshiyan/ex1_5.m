%% JJ林俊杰《进阶》
clear; clc;

%% 定义 G 大调频率字典 (1=G)
% 中音区
f1 = 392.00; f2 = 440.00; f3 = 493.88; f4 = 523.25;
f5 = 587.33; f6 = 659.25; f7 = 739.99;
% 高音区
f1h = f1*2;  f2h = f2*2;  f3h = f3*2;  f4h = f4*2;
f5h = f5*2;  f6h = f6*2;  f7h = f7*2;

%% 定义发声核心逻辑 (吉他谐波模型)
fs = 8000;
bpm = 78;                
t_beat = 60 / bpm; % 1拍的时间 (78 BPM 下约等于 0.769 秒)

t = @(beats) 0 : 1/fs : beats*t_beat - 1/fs;
% 衰减包络
shape = @(beats)(1 - exp(-80 * t(beats))) .* exp(-3 * t(beats)) .* (1 - exp(-50 * (beats*t_beat - t(beats))));
% 吉他谐波比例 
music_with_harmonics =  @(f, beats) ( ...
    1.0 * sin(2 * pi * f * t(beats)) + ... % 基音
    0.5 * sin(2 * pi * 2 * f * t(beats)) + ... % 二次谐波
    0.2 * sin(2 * pi * 3 * f * t(beats)) + ... % 三次谐波
    0.1 * sin(2 * pi * 4 * f * t(beats))   ... % 四次谐波
    ) .* shape(beats);

R = @(beats) zeros(1, length(t(beats)));                     % 休止

%% ==================  乐谱逐小节翻译 ==================


% 1
M1 = [R(0.5), music_with_harmonics(f3, 0.5), music_with_harmonics(f3, 0.5), music_with_harmonics(f3, 0.25), music_with_harmonics(f3, 0.25), music_with_harmonics(f3, 0.75), music_with_harmonics(f2, 0.25), music_with_harmonics(f2, 0.75), music_with_harmonics(f1, 0.25)];
% 2
M2 = [music_with_harmonics(f4, 2.0), R(0.5), music_with_harmonics(f1, 0.5), music_with_harmonics(f4, 0.5), music_with_harmonics(f4, 0.75)];
% 3
M3 = [music_with_harmonics(f4, 0.5), music_with_harmonics(f3, 0.5), music_with_harmonics(f3, 1.0), R(1.0), music_with_harmonics(f3, 0.5), music_with_harmonics(f3, 0.25), music_with_harmonics(f3, 0.25)];
% 4
M4 = [music_with_harmonics(f3, 0.5), music_with_harmonics(f2, 0.5), music_with_harmonics(f2, 1.0), R(1.0), R(1.0)];


% 5
M5 = [R(0.5), music_with_harmonics(f3, 0.5), music_with_harmonics(f3, 0.5), music_with_harmonics(f3, 0.25), music_with_harmonics(f3, 0.25), music_with_harmonics(f3, 0.75), music_with_harmonics(f2, 0.25), music_with_harmonics(f2, 0.75), music_with_harmonics(f3, 0.25)];
% 6
M6 = [music_with_harmonics(f4, 2.0), R(0.75), music_with_harmonics(f3, 0.25), music_with_harmonics(f6, 0.5), music_with_harmonics(f5, 0.5)];
% 7
M7 = [music_with_harmonics(f5, 0.5), music_with_harmonics(f3, 0.5), music_with_harmonics(f3, 1.0), R(0.75), music_with_harmonics(f3, 0.25), music_with_harmonics(f6, 0.5), music_with_harmonics(f5, 0.5)];
% 8
M8 = [music_with_harmonics(f5, 0.5), music_with_harmonics(f2, 0.5), music_with_harmonics(f2, 1.0), R(1.0), R(1.0)];


% 9
M9  = [R(0.5), music_with_harmonics(f4, 0.25), music_with_harmonics(f4, 0.25), music_with_harmonics(f4, 0.25), music_with_harmonics(f4, 0.25), music_with_harmonics(f4, 0.5), music_with_harmonics(f5, 0.5), music_with_harmonics(f4, 0.5), music_with_harmonics(f4, 1.0)];
% 10
M10 = [R(0.5), music_with_harmonics(f3, 0.25), music_with_harmonics(f3, 0.25), music_with_harmonics(f3, 0.25), music_with_harmonics(f3, 0.25), music_with_harmonics(f3, 0.5), music_with_harmonics(f4, 0.5), music_with_harmonics(f3, 0.5), music_with_harmonics(f3, 1.0)];
% 11
M11 = [R(0.5), music_with_harmonics(f2, 0.25), music_with_harmonics(f2, 0.25), music_with_harmonics(f2, 0.25), music_with_harmonics(f2, 0.25), music_with_harmonics(f2, 0.5), music_with_harmonics(f3, 0.5), music_with_harmonics(f2, 0.5), R(1.0)];
% 12
M12 = [R(0.5), music_with_harmonics(f1, 0.25), music_with_harmonics(f1, 0.25), music_with_harmonics(f1, 0.25), music_with_harmonics(f1, 0.25), music_with_harmonics(f1, 0.5), music_with_harmonics(f2, 0.5), music_with_harmonics(f3, 0.5), music_with_harmonics(f3, 1.0)];

% 13
M13 = [R(0.5), music_with_harmonics(f4, 0.25), music_with_harmonics(f4, 0.25), music_with_harmonics(f4, 0.25), music_with_harmonics(f4, 0.25), music_with_harmonics(f4, 0.5), music_with_harmonics(f5, 0.5), music_with_harmonics(f6, 0.5), music_with_harmonics(f6, 1.0)];
% 14
M14 = [R(0.5), music_with_harmonics(f3, 0.25), music_with_harmonics(f3, 0.25), music_with_harmonics(f3, 0.25), music_with_harmonics(f3, 0.25), music_with_harmonics(f3, 0.5), music_with_harmonics(f5, 0.5), music_with_harmonics(f6, 0.5), R(1.0)];
% 15
M15 = [R(0.5), music_with_harmonics(f4, 0.25), music_with_harmonics(f4, 0.25), music_with_harmonics(f4, 0.25), music_with_harmonics(f4, 0.25), music_with_harmonics(f4, 0.5), music_with_harmonics(f5, 0.5), music_with_harmonics(f6, 0.5), music_with_harmonics(f6, 1.0)];
% 16
M16 = [R(0.5), music_with_harmonics(f6, 0.25), music_with_harmonics(f6, 0.25), music_with_harmonics(f6, 0.25), music_with_harmonics(f6, 0.25), music_with_harmonics(f6, 0.5), music_with_harmonics(f7, 0.5), music_with_harmonics(f7, 0.5), music_with_harmonics(f7, 1.0)];



%%  组装乐曲并播放

song = [M1, M2, M3, M4, M5, M6, M7, M8, M9, M10, ...
        M11, M12, M13, M14, M15, M16];

disp(['合成完毕！当前设定 BPM = ', num2str(bpm), '，正在播放...']);
sound(song, fs);

music_safe = song / max(abs(song));
filename = '1-5.wav'; 

% 写入音频文件，使用归一化后的安全数据
audiowrite(filename, music_safe, fs);


disp(['音频已成功保存为: ', filename]);