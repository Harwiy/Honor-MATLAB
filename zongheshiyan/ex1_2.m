%% 第二问 修正乐音


%% 该曲谱为F调，则 1 2 3 4 5 6 7对应 F G A B C D E F,其中由图可知 F频率为349.23HZ
%% 定义各音名频率

clear;clc;close all;
f_1 = 349.23;
f_2 = 392;
f_5 = 523.25;
f_6 = 587.33;
f_6_low = f_6 /2;


%%抽样频率为8kHZ的的正弦信号表示乐音
fs = 8000;%%fs为抽样频率

A = 1;

t_beat = 0.5;

% 时间轴
t = @(beats) 0 : 1/fs : beats*t_beat - 1/fs;


%% 通过包络修正乐音
shape = @(beats)(1 - exp(-80 * t(beats))) .* exp(-3 * t(beats)) .* (1 - exp(-50 * (beats*t_beat - t(beats))));

music = @(f,beats) shape(beats) .* sin(2 * pi * f * t(beats));
%%第一小节
music_1 = music(f_5 , 1);
music_2 = music(f_5 , 0.5);
music_3 = music(f_6 , 0.5);

%%第二小节
music_4 = music(f_2 , 2);

%%第三小节
music_5 = music(f_1 , 1);
music_6 = music(f_1 , 0.5);
music_7 = music(f_6_low , 0.5);

%%第四小节 
music_8 = music(f_2 , 2);


music_all = [music_1 , music_2 , music_3 , music_4 , music_5 , music_6 , music_7 , music_8];
sound(music_all , fs);



%% 画出包络图像
figure;
t_shape = t(1);         % 获取 1 个节拍的时间轴
shape_curve = shape(1); % 使用 shape 函数计算对应的包络值

plot(t_shape, shape_curve, 'LineWidth', 2);
title('音量包络图像');
xlabel('时间 (秒)');
ylabel('幅度');
grid on;


%% 导出为 WAV 音频文件
filename = '1-2.wav'; 

% 写入音频文件 (参数依次为：文件名，音频数据，采样率)
audiowrite(filename, music_all, fs);

disp(['音频已成功保存为: ', filename]);