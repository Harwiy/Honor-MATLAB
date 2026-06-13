% 清除环境
clear; clc; close all;

% 设置角度和半径的网格精度
theta = linspace(0, 2*pi, 100);

figure;
hold on;

% 1. 绘制顶部平面 y = 2 (半径从 0 到 sqrt(2))
r_top = linspace(0, sqrt(2), 50);
[R_top, Theta_top] = meshgrid(r_top, theta);
X_top = R_top .* cos(Theta_top);
Z_top = R_top .* sin(Theta_top);
Y_top = 2 * ones(size(X_top));
surf(X_top, Y_top, Z_top, 'FaceColor', '#0072BD', 'EdgeColor', 'none', 'FaceAlpha', 0.6);

% 2. 绘制底部内圈平面 y = 1 (半径从 0 到 1)
r_bot = linspace(0, 1, 50);
[R_bot, Theta_bot] = meshgrid(r_bot, theta);
X_bot = R_bot .* cos(Theta_bot);
Z_bot = R_bot .* sin(Theta_bot);
Y_bot = ones(size(X_bot));
surf(X_bot, Y_bot, Z_bot, 'FaceColor', '#77AC30', 'EdgeColor', 'none', 'FaceAlpha', 0.8);

% 3. 绘制外圈抛物面侧壁 y = x^2 + z^2 (半径从 1 到 sqrt(2))
r_side = linspace(1, sqrt(2), 50);
[R_side, Theta_side] = meshgrid(r_side, theta);
X_side = R_side .* cos(Theta_side);
Z_side = R_side .* sin(Theta_side);
Y_side = R_side.^2;
surf(X_side, Y_side, Z_side, 'FaceColor', '#D95319', 'EdgeColor', 'none', 'FaceAlpha', 0.6);

% 图像渲染和坐标轴设置
xlabel('X 轴', 'FontWeight', 'bold');
ylabel('Y 轴', 'FontWeight', 'bold');
zlabel('Z 轴', 'FontWeight', 'bold');
title('区域: \max(1, x^2 + z^2) \leq y \leq 2');
axis equal;
grid on;
view(30, 30);      % 设置初始观察视角
camlight;          % 添加光照让立体感更强
lighting gouraud;  % 设置平滑光照