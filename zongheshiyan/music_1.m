%%1.简单的合成音乐
%%（1）
fs = 8000;%抽样频率
note(523.25,0.5)%note1
note(523.25,0.25)%note2
note(587.33,0.25)%note3
note(392,1)%note4
note(349.23,0.5)%note5
note(349.23,0.25)%note6
note(293.66,0.25)%note7
note(392,1)%note8

%整个曲调
f = [523.25,523.25,587.33,392,349.23,349.23,293.66,392];
snum = fs*[0.5,0.25,0.25,1,0.5,0.25,0.25,1];%每个音调采样点的个数
N = length(snum);	
music1 = zeros(1,N);
n = 1;
for num = 1:N	
    t = 1/fs:1/fs:snum(num)/fs;	%时间
    music1(n:n+snum(num)-1) = sin(2*pi*f(num)*t);		
    n = n+snum(num);
end
sound(music1,8000);		

%%（2）包络修正
music2 = zeros(1,N);	
n = 1;
for num = 1:N		
    t = 1/fs:1/fs:(snum(num))/fs;	
    P = zeros(1,snum(num));		%P存储包络
    L = (snum(num))*[0 2/8 6/8 1];%包络线端点对应的横坐标
    T = [0 1 1 0];				%包络线端点对应的纵坐标
    b = 1:1:snum(num);		%产生包络线抽样点
    s = 1;
    for k = 1:3   
        P(s:L(k+1)-1)=(T(k+1)-T(k))/(L(k+1)-L(k))*(b(s:L(k+1)-1)-L(k+1)*ones(1,L(k+1)-s))+T(k+1)*ones(1,L(k+1)-s);
        %包络线直线方程通式
        s = L(k+1);
    end
    music2(n:n+snum(num)-1) = sin(2*pi*f(num)*t).*P(1:snum(num));
    n = n+snum(num);
end
sound(music2,8000);
figure
subplot(2,1,1),plot(music2),title('包络修正后的音乐')

%%(3):升高八度
fs = 8000;
f = 2*[523.25,523.25,587.33,392,349.23,349.23,293.66,392];
snum = fs*[0.5,0.25,0.25,1,0.5,0.25,0.25,1];
N = length(snum);	
music2 = zeros(1,N);	
n = 1;
for num = 1:N		
    t = 1/fs:1/fs:(snum(num))/fs;	
    P = zeros(1,snum(num));		
    L = (snum(num))*[0 2/8 6/8 1];							
    T = [0 1 1 0];				
    b = 1:1:snum(num);		
    s = 1;
    for k = 1:3   
        P(s:L(k+1)-1) = (T(k+1)-T(k))/(L(k+1)-L(k))*(b(s:L(k+1)-1)-L(k+1)*ones(1,L(k+1)-s))+T(k+1)*ones(1,L(k+1)-s);
        s = L(k+1);
    end
    music2(n:n+snum(num)-1) = sin(2*pi*f(num)*t).*P(1:snum(num));
    n = n+snum(num);
end
sound(music2,8000);

%%(3):降低八度
fs = 8000;
f = 0.5*[523.25,523.25,587.33,392,349.23,349.23,293.66,392];
snum = fs*[0.5,0.25,0.25,1,0.5,0.25,0.25,1];
N = length(snum);	
music2 = zeros(1,N);	
n = 1;
for num = 1:N
    t = 1/fs:1/fs:(snum(num))/fs;	
    P = zeros(1,snum(num));		
    L = (snum(num))*[0 2/8 6/8 1];
    T = [0 1 1 0];				
    b = 1:1:snum(num);		
    s = 1;
    for k = 1:3   
        P(s:L(k+1)-1) = (T(k+1)-T(k))/(L(k+1)-L(k))*(b(s:L(k+1)-1)-L(k+1)*ones(1,L(k+1)-s))+T(k+1)*ones(1,L(k+1)-s);
        s = L(k+1);
    end
    music2(n:n+snum(num)-1) = sin(2*pi*f(num)*t).*P(1:snum(num));
    n = n+snum(num);
end
sound(music2,8000);

%%(4):加入谐波分量
fs = 8000;
f = [523.25,523.25,587.33,392,349.23,349.23,293.66,392];
snum = fs*[0.5,0.25,0.25,1,0.5,0.25,0.25,1];
N = length(snum);	
music = zeros(1,N);
n = 1;
for num = 1:N
    t = 1/fs:1/fs:(snum(num))/fs;		
    P = zeros(1,snum(num));		
    L = (snum(num))*[0 2/8 6/8 1];							
    T = [0 1 1 0];				
    b = 1:1:snum(num);		
    s = 1;
    for k = 1:3   
        P(s:L(k+1)-1) = (T(k+1)-T(k))/(L(k+1)-L(k))*(b(s:L(k+1)-1)-L(k+1)*ones(1,L(k+1)-s))+T(k+1)*ones(1,L(k+1)-s);
        s = L(k+1);
    end
    m = [1 0.3 0.2];			%波形幅值矩阵
    ss = zeros(1,length(t));
    for i = 1:length(m)
        ss = ss+m(i)*sin(2*i*pi*f(num)*t);		%加谐波
    end
    music(n:n+snum(num)-1) = ss.*P(1:snum(num)); 
    n = n+snum(num);
end
sound(music,8000);
subplot(2,1,2),plot(music),title('加入谐波后的音乐波形')

%%自选音乐：两只老虎
fs = 8000;
f = [261.63 293.66	329.63	261.63	261.63	293.66	329.63	261.63	329.63	349.23  392 329.63	349.23	392];
snum = fs*[0.5,0.5,0.5,0.5,0.5,0.5,0.5,0.5,0.5,0.5,1,0.5,0.5,1];
N = length(snum);
music = zeros(1,N);
n = 1;
for num = 1:N		
    t = 1/fs:1/fs:(snum(num))/fs;	
    P = zeros(1,snum(num));		
    L = (snum(num))*[0 2/8 6/8 1];
	T = [0 1 1 0];						
    b = 1:1:snum(num);		
    s = 1;
    for k = 1:3   
        P(s:L(k+1)-1) = (T(k+1)-T(k))/(L(k+1)-L(k))*(b(s:L(k+1)-1)-L(k+1)*ones(1,L(k+1)-s))+T(k+1)*ones(1,L(k+1)-s);
        s = L(k+1);
    end
    m = [1 0.3 0.2];			
    ss = zeros(1,length(t));
    for i = 1:length(m)
        ss = ss+m(i)*sin(2*i*pi*f(num)*t);
    end
    music(n:n+snum(num)-1) = ss.*P(1:snum(num)); 
    n = n+snum(num);
end
sound(music,8000);

function note(f,t)
fs=8000;
f1=f;
snum1=fs*t;
t1=1/fs:1/fs:snum1/fs;
note1=sin(2*pi*f1*t1);
sound(note1,8000);
end

