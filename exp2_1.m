clear;clc;close all;



%画出未延拓方波图像
E = 2;
N = 10;
N1 = 2;

x = find(N, N1, E);
n = (0:N-1);
figure("Name",'kron 延拓前后图像的对比','Position',[100,100,800,600])
subplot(2,1,1);
stem(n,x,"filled",'LineWidth',1.5);
ylim([0,E+0.5]);
title(sprintf('未延拓方波图像（N=%d, N1=%d,E=%d）',N,N1,E));
xlabel('n');
ylabel('x[n]');
grid on;
ylim([0,E+0.5]);
xlim([-11,30]);



%画出kron延拓后的方波图像
x_T = kron(ones(4,1),x);
%依旧保持上述单周期图像的零点不动
n_T = (-N:3*N-1);

subplot(2,1,2);
stem(n_T,x_T,"filled",'LineWidth',1.5);
title(sprintf('kron延拓后的方波图像（N=%d, N1=%d,E=%d）',N,N1,E));
xlabel('n');
ylabel('x[n]');
grid on;
ylim([0,E+0.5]);
xlim([-11,30]);


%画出N=10, N1=2,E=2的频谱图
figure("Name", 'N=10, N1=2,E=2的频谱图', 'Position', [150,150, 800, 600]);

ak_1 = Fourier(x, N);
k = (0:N-1);
subplot(2,1,1);
stem(k, ak_1, 'filled', 'r', 'LineWidth', 1.5);
title(sprintf('未作平移傅里叶级数系数 a_k (N=%d, N1=%d)', N, N1));
xlabel('k'); 
ylabel('a_k');
grid on;
ylim([0,1.5]);

ak_1_change = fftshift(ak_1);
k_change = -N/2:N/2 - 1;
subplot(2,1,2);
stem(k_change,ak_1_change,'r',"filled",'LineWidth',1.5);
xlabel('k_change');
ylabel('ak_1_change');
title(sprintf('平移后的傅里叶级数系数 a_k (N=%d, N1=%d)',N,N1));
grid on;
ylim([0,1.5]);



%N不变，N1变化分析：N=10, N1=1,  4

N  = 10;  N1_arr = [1,4];
figure('Name', ' N不变，N1变化的频谱图', 'Position', [200, 200, 800, 600]);
for i = 1:length(N1_arr)
    
    N1_now = N1_arr(i);
    x = find(N,N1_now,E);
    ak_now = Fourier(x,N);
    ak_now_change = fftshift(ak_now);
    subplot(2,1,i);
    stem(k_change,ak_now_change,"filled",'LineWidth',1.5);
    xlabel('k');
    ylabel('ak');
    grid on;
    title(sprintf('N=10, N1=%d的频谱图',N1_now));
end



%N1不变，N变化分析：N=5,20   , N1=2

 N_arr = [5,20,80];  N1  = 2;
figure('Name', ' N1不变，N变化的频谱图', 'Position', [250, 250, 800, 600]);
for i = 1:length(N_arr)
    
    N_now = N_arr(i);
    x = find(N_now,N1,E);
    ak_now = Fourier(x,N_now);
    ak_now_change = fftshift(ak_now);
    k_change = -N_now/2:N_now/2 - 1;
    subplot(3,1,i);
    stem(k_change,ak_now_change,"filled",'r','LineWidth',1.5);
    xlabel('k');
    ylabel('ak');
    grid on;
    title(sprintf('N=%d, N1=2的频谱图',N_now));
end






%创建N维列向量，来模拟离散函数x[n]
function x = find(N, N1, E)
y = zeros(N, 1);
y(1: N1+1) = E;
y(N-N1+1: N) = E;
x = y;
end

%创建计算傅里叶级数的函数，命名为Fourier
%形式参数 N为周期，N1为脉冲半宽度，E为方波的幅度

function ak = Fourier(x,N)

%创建W矩阵，其中n，k都从1到N-1

k = (0:N-1)';
n = (0:N-1);
w0 = 2*pi/N;

W = exp(-1j*k*n*w0);
%计算系数
ak = real(W*x/N);
end
