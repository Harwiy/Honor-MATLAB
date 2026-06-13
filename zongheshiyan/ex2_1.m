%% (1) 载入 guitar.mat
clear; clc;close all;


%读取 wav 文件

file_name = 'fmt.wav';
[y, fs] = audioread(file_name); % y  : 载入的音频数据流 fs : 该音频文件自带的采样率

%播放音乐
disp(['播放音乐: ', file_name]);
disp(['采样率为: ', num2str(fs), ' Hz']);
sound(y, fs);

disp('载入 guitar.mat 文件..');
load('guitar.mat'); 


% 画出 wave2proc 的波形
figure;
plot(wave2proc, 'LineWidth', 1); % 

title('信号波形 (wave2proc)');
xlabel('采样点 (n)');
ylabel('幅度');
grid on;

