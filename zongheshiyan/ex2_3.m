clear; clc;close all;

% 读取全曲音频
[y_full, fs] = audioread('fmt.wav');
x_full = y_full(:).'; % 统一转为行向量
N_full = length(x_full);

win_len = round(0.05 * fs); 
% 算出一个 0.05秒（50毫秒）的时间窗口里包含多少个采样点。

energy = movmean(x_full.^2, win_len);
% x_full.^2 是把波形平方（计算能量），movmean 是滑动平均。连起来就是：计算这首歌每时每刻的"短时能量"。

env_thresh = max(energy) * 0.1; 
% 找出整首歌最响（能量最大）的地方，取它的 10% 作为"门槛（阈值）"。

is_active = energy > env_thresh;
% 挨个判断：大于门槛的标为 1（代表有声音），小于的标为 0（代表静音）。得到一个 0 和 1 组成的数组。

diff_active = diff([0, is_active]);
% 做差分（后一个减前一个）。0变1会得到 1（说明音符开始了），1变0会得到 -1（说明音符结束了）。

start_idx = find(diff_active == 1);
% 把所有算出 1 的位置（也就是每个音符的起点）找出来。

end_idx = find(diff_active == -1);
%把所有算出 -1 的位置（也就是每个音符的终点）找出来。

num_notes = min(length(start_idx), length(end_idx));
% 数一数一共切出了多少个音符。用 min 是为了防止最后一个音符还没结束录音就断了，导致起点比终点多一个。

% 预分配矩阵，用于存储全曲特征
f0_array = zeros(1, num_notes);
weights_matrix = zeros(num_notes, 5); % 存储各音符的 A1~A5 权值
note_names_cell = cell(1, num_notes); % 存储各音符的音名

fprintf('\n====== 第 2题第(3) 问 乐曲自动分析 ======\n');
fprintf('%-6s | %-8s | %-5s | %-30s\n', '音符', '基频(Hz)', '音名', '谐波相对权值 (A1~A5)');
fprintf('-----------------------------------------------------------------\n');

% 音名映射表 (完全沿用你的 2-2 设定)
names = {'A', 'A#', 'B', 'C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#'};

for idx = 1:num_notes
    s = start_idx(idx);
    e = end_idx(idx);
    len = e - s;
 
    x = x_full( s + floor(len*0.25) : s + floor(len*0.75) );
    % 跳过前 25% 的杂音，也扔掉后 25% 的尾音，只切出中间最稳定的 50% 波形。

    N = length(x);
    if N < fs * 0.05, continue; end 
    % 防噪过滤：如果切出来的这段波形还不到 0.05秒，说明这是个短促的杂音（比如碰了一下麦克风），直接 continue 跳过，不分析了。

    % 傅里叶变换
    n = 0:N-1;
    k = 0:floor(N/2);
    W = (1/N) * exp(-1j * 2 * pi * k' * n / N); 
    X = x * W.';
    mag = abs(X);
    mag(2:end) = 2 * mag(2:end);

    freq_axis = k * (fs / N);

    % 寻找基频 f0-
    threshold = max(mag) * 0.3; 
    % 找到最高的山峰，取它高度的 40% 作为找基频的门槛。

    peak_indices = find(mag > threshold); 
    if isempty(peak_indices), continue; end
    % 找出所有超过门槛的峰值。如果一个都没找到，说明这没声音，跳过。

    max_idx = peak_indices(1); 
    f0 = freq_axis(max_idx);
    f0_array(idx) = f0;
    % 拿超过门槛的第一个峰（频率最低的那个大峰）作为基频 f0，并存到我们的数组里。

    % 计算音调/音名 
    semitones = round(12 * log2(f0 / 440));
    %标准音 A4=440Hz 为基准，算当前的 f0 距离它差了多少个"半音（semitones）"。

    note_idx_mod = mod(semitones, 12); 
    if note_idx_mod < 0, note_idx_mod = note_idx_mod + 12; end
    note_name = names{note_idx_mod + 1};
    % 把半音差除以 12 取余数，去准备好的 names 字典里查出它是 A, B, C... 里的哪一个。

    octave = floor((semitones + 9) / 12) + 4;
    note_str = sprintf('%s%d', note_name, octave);
    note_names_cell{idx} = note_str;
    %算出它是第几个八度

    % 提取谐波 1~5
    A1_idx = max_idx;
    A1 = max(mag(max(1, A1_idx-3):min(length(mag), A1_idx+3))); 
    % 在基频 f0 左右偏差 3 个点的范围内，找出最高点，这就是真正的基波幅度 A1。

    relative_weights = zeros(1, 5);
    for i = 1:5
        target_f = i * f0;
        % 目标频率：找第 1、2、3、4、5 倍频（谐波）。

        [~, h_idx] = min(abs(freq_axis - target_f));
        search_win = max(1, h_idx-3):min(length(mag), h_idx+3); 
        harmonic_amp = max(mag(search_win));
        % 去目标频率附近（正负3个点）寻找最大的峰值，这就是该次谐波的绝对幅度。

        relative_weights(i) = harmonic_amp / A1;
        %除以 A1 做归一化，算出它是 A1 的百分之几。
    end
    weights_matrix(idx, :) = relative_weights;
    % 把算出来的 5 个相对比例存进大矩阵里。

    fprintf('Note %02d | %6.2f   | %-4s  | [%.2f, %.2f, %.2f, %.2f, %.2f]\n', ...
        idx, f0, note_str, relative_weights);
    
end


save('guitar_features.mat', 'weights_matrix', 'f0_array', 'note_names_cell');



figure('Name', 'fmt.wav 全曲自动分析结果', 'Color', 'w'); 

% 旋律线
subplot(2,1,1);

stem(1:num_notes, f0_array, '-.d', 'LineWidth', 1.5, ...
    'Color', [0.2 0.3 0.5], 'MarkerFaceColor', [0.4 0.6 0.8], 'MarkerSize', 6);
hold on; 


for i = 1:num_notes
    if f0_array(i) > 0
        text(i, f0_array(i) + 25, note_names_cell{i}, ...
            'HorizontalAlignment', 'center', ...
            'FontName', 'Arial', 'FontWeight', 'bold', 'Color', [0.3 0.3 0.3], 'FontSize', 9);
    end
end
hold off;

title('全曲旋律线分析 (基频随时间变化)', 'FontSize', 12, 'FontWeight', 'bold');
xlabel('音符序号'); ylabel('基频 f_0 (Hz)');

grid on;
set(gca, 'GridLineStyle', ':', 'GridAlpha', 0.7);

% 音色
subplot(2,1,2);

plot(1:num_notes, weights_matrix(:, 1:5), '-^', 'LineWidth', 1.5, 'MarkerSize', 5);
legend('A1', 'A2', 'A3', 'A4', 'A5', 'Location', 'eastoutside');

title('各音符谐波相对权值变化 (吉他音色特征)', 'FontSize', 12, 'FontWeight', 'bold');
xlabel('音符序号'); ylabel('相对幅度');
grid on;
set(gca, 'GridLineStyle', ':', 'GridAlpha', 0.7);