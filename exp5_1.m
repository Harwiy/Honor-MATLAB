clc;clear;close all;
%%计算相关函数，由于tau仅在-2到2上取值不为0，所以将时间范围限制在正负2


t1 = -3; t2 = 3;
N = 1000; 
t = linspace(t1,t2,N);
delta_t = t(2)-t(1);


x1 = heaviside(t) - heaviside(t-1);
x2 = heaviside(t) - heaviside(t-1) + 2*(heaviside(t-1) - heaviside(t-2));

figure('Name','时域','Position',[100,100,800,600]);
subplot(3,1,1);
plot(t,x1,'r','LineWidth',2);
title('原始信号x1(t)');
xlabel('t');
ylabel('x1(t)');
xlim([-3,3]);
ylim([0,2]);
grid on;

subplot(3,1,2);
plot(t,x2,'m','LineWidth',2);
title('原始信号x2(t)');
xlabel('t');
ylabel('x2(t)');
xlim([-3,3]);
grid on;

% 时域计算互相关

[Value , Step] = xcorr(x1 , x2 );
R = Value * delta_t;
tau = Step * delta_t;

% 绘图
subplot(3,1,3);
plot(tau, R,'LineWidth', 2);
title('利用xcorr计算相关函数');
xlabel('tau');
ylabel('R(tau)');
xlim([-3,3]);
grid on;

% %频域计算
w1 = -50*pi;
w2 = 50*pi;
M = 3000;
w = linspace(w1,w2,M);
%相关函数频域函数

delta_tau = tau(2)-tau(1);
A = exp(-1j*w'*tau);
Rw = A * R'*(delta_tau);





%x1(t) x2(t)频域函数；
x1 = heaviside(tau) - heaviside(tau-1);
x2 = heaviside(tau) - heaviside(tau-1) + 2*(heaviside(tau-1) - heaviside(tau-2));
A1 = exp(-1j*w'*tau);
Aw1 = A1 * x1'*(delta_tau);
A2 = exp(-1j*w'*tau);
Aw2 = A2 * x2'*(delta_tau);


%x1(w)x2*(w)
Rww = Aw1 .*conj(Aw2);


%绘图
figure('Name','频域','Position',[600,300,800,600]);
u = tiledlayout(3,2);

nexttile;
plot(w,abs(Aw1),'LineWidth',2);
title("|x1(w)|");
xlabel('w');
xlim([-50,50]);

nexttile;
plot(w,abs(Aw2),'LineWidth',2);
title("|x2(w)|");
xlabel('w');
xlim([-50,50]);

nexttile([1,2]);
plot(w,abs(Rww),'LineWidth',2);
title('|x1(w)x2*(w)|');
xlabel('w');
xlim([-10,10]);

nexttile([1,2]);
plot(w,abs(Rw),'LineWidth',2);
title('|R(w)|');
xlabel('w');
xlim([-10,10]);



