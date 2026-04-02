clear;clc;close all;

T = 1; T1 = 1/4; E= 2;
M = 100;
w0 = 2*pi/T;
%N为采样频率；

N = 1000;
t = linspace(-T/2,T/2,N+1);%分成n个小段，即添加N+1个点；
t(end) = [];


%给x赋值
x = zeros(N,1);
x(abs(t)<= T1) = E;
k = (-M/2:M/2);

%求矩阵A
A = exp(-1*j*w0*k'*t);

ak1 = A*x/N;

ak = real(ak1);


%绘制x的振幅谱和相位谱

figure('Name','相位谱与振幅谱','Position',[100,100,800,600]);
subplot(2,1,1);
stem(k,abs(ak),'m','filled',  'MarkerSize', 4);

xlabel('k');
ylabel('|ak|');
title('振幅谱')
grid on;

subplot(2,1,2);
stem(k,angle(ak),'m','filled', 'MarkerSize', 4);
xlabel('k');
ylabel('ψ');
title('相位谱');
grid on;


N_arr = [30,100];
figure("Name",'恢复信号与原信号对比','Position',[200,200,800,600]);
for i = 1:length(N_arr)
    N_now = N_arr(i);
    
    idx = (k >= -N_now/2) & (k <= N_now/2);
    k_now = k(idx);     
    ak_now = ak(idx); 
  
     B = exp(1j*w0*t'*k_now);
    x_now = B*ak_now;
   
    subplot(2,1,i);
    plot(t,x,'LineWidth',1.5);hold on;
    plot(t,x_now,'r','LineWidth',1.5);
    title(sprintf('用N = %d恢复原信号',N_now));
    xlabel('t');
    ylabel('x');
    legend('原信号','恢复信号');
    grid on;

end
