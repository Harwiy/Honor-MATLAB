clear; clc; close all;

t1 = -1/2;
t2 = 1/2;
 N = 1000;
 K = 2000;

t = linspace(t1,t2,N+1);
y = zeros(size(t));
y = 2 - 4*abs(t);



w1 = -20*pi;
w2 = 20*pi;
w = linspace(w1,w2,K);
A = exp(-1j*w'*t);
Fw =  real((t2-t1)*A*y'/N);



t1 = -1/4;
t2 = 1/4;
t_g = linspace(t1,t2,N+1);

g = 2*ones(size(t_g));
B = exp(-1j*w'*t_g);
Gw =  (t2-t1)*B*g'/N;

Fw_g = real(Gw.*Gw);
figure("Name",'两种方式得到的频谱图','Position',[300,300,800,600]);
subplot(2,1,1);

plot(w,Fw,"LineWidth",2);
title(sprintf('直接傅里叶变换的频谱图'));
xlabel('w');
ylabel('F(w)');
grid on;


subplot(2,1,2);

plot(w,Fw_g,"LineWidth",2);
title(sprintf('由G(x)与自身卷积得到的频谱图'));
xlabel('w');
ylabel('F(w)');
grid on;