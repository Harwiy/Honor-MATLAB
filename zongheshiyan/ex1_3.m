%% 第三问 升高八度 下降八度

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



%% 高低八度
music_shift = @(f, beats, change)  shape(beats).* sin(2 * pi * (f * change) * t(beats)); % 注意这里的 f * k

%% 高八度
tone_up = 2;
music_up = [music_shift(f_5, 1, tone_up) , music_shift(f_5, 0.5, tone_up) , music_shift(f_6, 0.5, tone_up) , ...
            music_shift(f_2, 2, tone_up) , music_shift(f_1, 1, tone_up)   , music_shift(f_1, 0.5, tone_up) , ...
            music_shift(f_6_low, 0.5, tone_up) , music_shift(f_2, 2, tone_up)];

%% 低八度
tone_down = 0.5;
music_down = [music_shift(f_5, 1, tone_down) , music_shift(f_5, 0.5, tone_down) , music_shift(f_6, 0.5, tone_down) , ...
              music_shift(f_2, 2, tone_down) , music_shift(f_1, 1, tone_down)   , music_shift(f_1, 0.5, tone_down) , ...
              music_shift(f_6_low, 0.5, tone_down) , music_shift(f_2, 2, tone_down)];



disp('原调');
sound(music_all, fs);   
pause(5);             % 间隔一秒
disp('升高八度');
sound(music_up, fs);
pause(5);

disp('降低八度');
sound(music_down, fs);


filename_orig = '1-3_original.wav';
audiowrite(filename_orig, music_all, fs);
disp(['原调音频已成功保存为：', filename_orig]);

% 2. 保存升高八度音频
filename_up = '1-3_up.wav';
audiowrite(filename_up, music_up, fs);
disp(['升高八度音频已成功保存为：', filename_up]);

% 3. 保存降低八度音频
filename_down = '1-3_down.wav';
audiowrite(filename_down, music_down, fs);
disp(['降低八度音频已成功保存为：', filename_down]);