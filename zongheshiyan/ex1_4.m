%第四问 谐波分量


%% 该曲谱为F调，则 1 2 3 4 5 6 7对应 F G A B C D E F,其中由图可知 F频率为349.23HZ
%% 定义各音名频率

clear;clc;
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

%包络
shape1 = @(beats) A * (t(beats)/max(t(beats))).^0.1 .* exp(-4 * t(beats)/max(t(beats)));

shape = @(beats) A * (1 - exp(-80 * t(beats))) .* exp(-3 * t(beats));
music = @(f,beats) shape(beats) .* sin(2 * pi * f * t(beats));
% 生成基波 + 谐波
% 基波(系数1.0) + 二次谐波(系数0.2) + 三次谐波(系数0.05)
% 谐波能量很小，不会掩盖基音，但能增加音色的"厚度"
music_with_harmonics = @(f, beats) ( ...
    1.0 * sin(2 * pi * f * t(beats)) + ... % 基音
    0.5 * sin(2 * pi * 2 * f * t(beats)) + ... % 二次谐波
    0.2 * sin(2 * pi * 3 * f * t(beats)) + ... % 三次谐波
    0.1 * sin(2 * pi * 4 * f * t(beats))   ... % 四次谐波
    ) .* shape(beats);


%% 不加谐波
% 第一小节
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


%%生成乐曲片段（谐波）
% 第一小节
music_with_harmonics_1 = music_with_harmonics(f_5 , 1);
music_with_harmonics_2 = music_with_harmonics(f_5 , 0.5);
music_with_harmonics_3 = music_with_harmonics(f_6 , 0.5);

% 第二小节
music_with_harmonics_4 = music_with_harmonics(f_2 , 2);

% 第三小节
music_with_harmonics_5 = music_with_harmonics(f_1 , 1);
music_with_harmonics_6 = music_with_harmonics(f_1 , 0.5);
music_with_harmonics_7 = music_with_harmonics(f_6_low , 0.5);

% 第四小节 
music_with_harmonics_8 = music_with_harmonics(f_2 , 2);

%% 5. 拼接、播放与可视化
music_with_harmonics_all = [music_with_harmonics_1 , music_with_harmonics_2 , music_with_harmonics_3 , music_with_harmonics_4 , music_with_harmonics_5 , music_with_harmonics_6 , music_with_harmonics_7 , music_with_harmonics_8];

disp('正在播放包含谐波且经过包络修正的合成音乐');
sound(music_with_harmonics_all , fs);


%% 画出加入谐波前后的时域波形对比
figure;
t_plot = t(1); % 获取第一小节的时间轴

% 为了看清波形细节，截取中间的一小段（第800到1000个采样点）进行放大
idx = 800:1000; 

plot(t_plot(idx), music_1(idx), '--', 'LineWidth', 1.5); 
hold on;
plot(t_plot(idx), music_with_harmonics_1(idx), '-', 'LineWidth', 1.5);

title('加入谐波前后的局部波形对比');
xlabel('时间 (秒)');
ylabel('幅度');
legend('未加谐波 (纯正弦波)', '加入谐波 (更像真实乐器)');
grid on;



%% 导出为 WAV 音频文件
% 将信号归一化（等比例缩小，让最大值绝对值变为 1），防止保存时被削波
music_safe = music_with_harmonics_all / max(abs(music_with_harmonics_all));
filename = '1-4--.wav'; 

% 写入音频文件，使用归一化后的安全数据
audiowrite(filename, music_safe, fs);


disp(['音频已成功保存为: ', filename]);