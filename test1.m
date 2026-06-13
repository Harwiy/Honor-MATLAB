% 1. 生成极坐标网格
% 半径 r 范围从 0 到 1 (曲面相交于 r=1)，角度 theta 从 0 到 2*pi
r = linspace(0, 1, 50);
theta = linspace(0, 2*pi, 100);
[R, Theta] = meshgrid(r, theta);

% 2. 转换为 X 和 Z 坐标 (注意这里中心轴是 Y 轴)
X = R .* cos(Theta);
Z = R .* sin(Theta);

% 3. 计算两个曲面的 Y 值
Y_bottom = R.^2;      % 下曲面：旋转抛物面 y = x^2 + z^2
Y_top = 2 - R;        % 上曲面：圆锥面 y = 2 - sqrt(x^2 + z^2)

% 4. 创建图形窗口并绘制
figure('Color', 'w');
hold on;
grid on;

% 绘制下曲面 (旋转抛物面，设置为蓝色，带一定透明度)
surf(X, Y_bottom, Z, 'FaceColor', '#0072BD', 'EdgeColor', 'none', 'FaceAlpha', 0.8);

% 绘制上曲面 (圆锥面，设置为橙色，带一定透明度)
surf(X, Y_top, Z, 'FaceColor', '#D95319', 'EdgeColor', 'none', 'FaceAlpha', 0.8);

% 5. 图形修饰
xlabel('X 轴', 'FontWeight', 'bold');
ylabel('Y 轴', 'FontWeight', 'bold');
zlabel('Z 轴', 'FontWeight', 'bold');
title('空间区域 \Omega', 'FontSize', 14);

% 添加图例
legend({'下边界: y = x^2 + z^2', '上边界: y = 2 - \sqrt{x^2 + z^2}'}, ...
       'Location', 'best', 'FontSize', 11);

% 保证各坐标轴比例一致，避免图形被拉伸
axis equal;

% 调整视角 (因为中心轴是 Y 轴，默认的视角可能看起来有些怪异，这里稍微调整)
view(45, 30); 

% 添加光照效果增强立体感
camlight;
lighting gouraud;
material shiny;

hold off;