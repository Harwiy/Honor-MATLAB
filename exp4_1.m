clear; clc; close all;

% t∈[-2,2],绘制矩形脉冲与频谱
N = 1000; %将积分转化为N段小区间求和
K = 1000;% 将w分成K段采样
t1 = -2;
t2 = 2;

t = linspace(t1,t2,N+1);
y = zeros(size(t));
y(t <=1 &t >= -1) = 1;
w1 = -8*pi;
w2 = 8*pi;
%计算傅里叶变换
w = linspace(w1,w2,K);

A = exp(-1j*w'*t);
Fw =  real((t2-t1)*A*y'/N);



figure("Name",'矩形脉冲与频谱','Position',[100,100,800,600]);
subplot(2,1,1);
plot(t,y,"LineWidth",2);
title("矩形脉冲");
xlabel('t');
ylabel('f(t)');
xlim([-2,2]);
ylim([0,1.5]);
grid on;


subplot(2,1,2);
plot(w,Fw,"LineWidth",2);
title("频谱图")
xlabel('w');
ylabel('F(w)');
grid on;


figure;
plot(w,angle(Fw));
ylim([-10,10]);

%计算恢复信号
K_w = K-1;

B = exp(1j*t'*w);
xt = real(B*Fw*(w2-w1)/(2*pi*K_w));


figure("Name",'原信号与恢复信号','Position',[200,200,800,600]);
plot(t,y,"LineWidth",2);hold on;
plot(t,xt,'r',"LineWidth",2);
xlabel('t');
ylabel('f(t)');
xlim([-2,2]);
ylim([0,1.5]);
legend('原信号','恢复信号');
grid on;