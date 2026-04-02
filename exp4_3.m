clear; clc; close all;


%%%先利用卷积性质求输出信号，即Yw =Hw*Vw(Vw为输出信号，Yw为输入信号）

%求出输入信号的傅里叶变换
t1 = -1;t2 = 2; N = 1000;
t = linspace(t1,t2,N+1);
Vt = zeros(size(t));

Vt(t>0 &t<1) = 1;


w1 = -200*pi;
w2 = 200*pi;
K = 5000;
w = linspace(w1,w2,K);

A = exp(-1j*w'*t);
Vw =  (t2-t1)*A*Vt'/N;

%计算输出信号的傅里叶变换
Hw = zeros(size(w));
Hw = 20./(20+j*w);
Yw = Vw.*Hw.'


K_w = K-1;

B = exp(1j*t'*w);
Yt = real(B*Yw*(w2-w1)/(2*pi*K_w));
figure("Name",'利用卷积性质计算结果','Position',[100,100,800,600]);
subplot(2,1,1);
plot(t,Yt,'LineWidth',2);
title('输出信号时域图');
xlabel('t');
ylabel('Y(t)');
ylim([0,1.2]);
grid on;


subplot(2,1,2);
plot(w,abs(Yw));
title('输出信号振幅谱');
xlabel('w');
ylabel('|Y(w)|');
ylim([0,1.2]);
xlim([-16*pi,16*pi]);
grid on;



%%%直接计算卷积求输出信号，即S(t)=H(t)*V(t)

M = 1000;
St = zeros(size(t));
for i=1:length(t)
    if t(i)>0
        m = linspace(0,t(i),M);
        delta = m(2)-m(1);
        Vtt = zeros(size(m));
        Vtt(m>=0 & m<=1) = 1;
        St(i) = sum(20*exp(-20*(t(i)-m)).*Vtt)*delta;
    end
end


w = linspace(w1,w2,K);

A = exp(-1j*w'*t);
Sw =  (t2-t1)*A*St'/N;
figure("Name",'卷积直接计算输出函数','Position',[150,150,800,600]);
subplot(2,1,1);
plot(t,St,'LineWidth',2);
title('输出信号时域图');
xlabel('t');
ylabel('Y(t)');
ylim([0,1.2]);
grid on;


subplot(2,1,2);
plot(w,abs(Sw));
title('输出信号振幅谱');
xlabel('t');
ylabel('|Y(w)|');
xlim([-16*pi,16*pi]);
grid on;


figure("Name",'输入函数的时域图和振幅谱','Position',[200,200,800,600]);
subplot(2,1,1);
plot(t,Vt,'LineWidth',2);
title('输入信号时域图');
xlabel('t');
ylabel('V(t)');
ylim([0,1.5]);
grid on;


subplot(2,1,2);
plot(w,abs(Vw));
title('输入信号振幅谱');
xlabel('t');
ylabel('|V(w)|');
xlim([-16*pi,16*pi]);

grid on;

K_w = K-1;

B = exp(1j*t'*w);
Ht = real(B*Hw.'*(w2-w1)/(2*pi*K_w));

figure("Name",'冲激响应的时域图和振幅谱','Position',[250,250,800,600]);
subplot(2,1,1);
plot(t,Ht,'LineWidth',2);
title('冲激响应时域图');
xlabel('t');
ylabel('H(t)');
ylim([0,25]);
grid on;


subplot(2,1,2);
plot(w,abs(Hw));
title('冲激响应振幅谱');
xlabel('t');
ylabel('|H(w)|');
xlim([-16*pi,16*pi]);
grid on;


figure("Name",'输出信号的时域图和振幅谱','Position',[300,300,800,600]);
subplot(2,1,1);
plot(t,Yt,'LineWidth',2);
title('输出信号时域图');
xlabel('t');
ylabel('Y(t)');
grid on;


subplot(2,1,2);
plot(w,abs(Yw));
title('输出信号振幅谱');
xlabel('t');
ylabel('|Y(w)|');
xlim([-16*pi,16*pi]);
grid on;




