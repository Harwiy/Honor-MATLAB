clear;clc;close all;
%%%求wc不同时的冲激响应时域图
%%频域范围取大点能更好的还原时域函数
w1 = -200*pi;
w2 = 200*pi;
K = 5000;%频域采样率
t1 = -2;
t2 = 2;
N = 1000;%时域采样率
t = linspace(t1,t2,N+1);
w = linspace(w1,w2,K+1);
wc = [2*pi,8*pi,32*pi];
Hw = zeros(length(wc), length(w));%wc不同时的Hw向量
Ht = zeros(length(wc), length(t));%wc不同时的Ht向量
figure('Name','不同wc对应的H(w)时域图','Position',[100,100,800,600]);
for i =1:length(wc)
    Hw(i,w<=wc(i) &w>=-wc(i)) = 1;
    B = exp(1j*t'*w);
    Ht(i,:) = real(B*Hw(i,:)'*(w2-w1)/(2*pi*K))';
    subplot(length(wc),1,i);
    plot(t,Ht(i,:));
    count = 2^(2*i-1);
    title(sprintf('wc = %dπ时H(w)的时域图',count));
    xlabel('t');
    ylabel('H(t)');
    grid on;
end
   
%%%求输入信号响应后的输出信号频谱，利用卷积形式求解
%%输入信号为ft，对应频域信号为fw，输出信号为Sw，对应时域信号为St
%%先求Sw
%定义输入信号时域函数，设A = 1；
ft = zeros(size(t));
ft(abs(t) <= 0.5) = 1;
%求出ft的傅里叶变换fw
A = exp(-1j*w'*t);
fw =  real((t2-t1)*A*ft'/N);

%%求输出信号的频域与时域函数
for i=1:length(wc)
    Sw = fw .*Hw(i,:)';
    B = exp(1j*t'*w);
    St = real(B*Sw*(w2-w1)/(2*pi*K));
    pos = 100 *(i+1);
    figure("Name",sprintf("wc = %dπ时的输出函数",2^(2*i-1)),'Position',[pos,pos,800,600]);
    subplot(2,1,1);
    plot(t,St,'LineWidth',2);
    title("时域图");
    xlabel('t');
    ylabel('S(t)');
    grid on;
    subplot(2,1,2);
    plot(w,Sw,'LineWidth',2);
    title("频域图");
    xlabel('w');
    ylabel('S(w)');
    xlim([-40*pi,40*pi]);
    grid on;
end