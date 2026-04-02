% 创建一个 2行 2列 的布局
t = tiledlayout(2, 2);

% 第一张图
nexttile;
plot(rand(1, 10));
title('图 1');

% 第二张图
nexttile;
plot(rand(1, 10), 'r');
title('图 2');

% 第三张图
nexttile;
plot(rand(1, 10), 'g');
title('图 3');

% 第四张图
nexttile;
plot(rand(1, 10), 'k');
title('图 4');