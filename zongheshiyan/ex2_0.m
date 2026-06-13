
clear; clc;


%读取 wav 文件

file_name = 'fmt.wav';
[y, fs] = audioread(file_name); % y  : 载入的音频数据流 fs : 该音频文件自带的采样率

%播放音乐
disp(['播放音乐: ', file_name]);
disp(['采样率为: ', num2str(fs), ' Hz']);
sound(y, fs);

