%%2.用傅里叶级数/变换分析音乐
FMT = audioread('fmt.wav'); 
sound(FMT); 
%%（1）
load guitar.mat
figure
len = length(wave2proc);
plot(1:len,wave2proc),title('wave2proc')

%%（2）
N = 243*10;   %重复十次                    
t = linspace(0,(N-1)/8000,N); 
f = [wave2proc;wave2proc;wave2proc;wave2proc;wave2proc;wave2proc;wave2proc;wave2proc;wave2proc;wave2proc]; 
OMG = 6000*pi; 
K = 6000; 
omg = linspace(0,OMG-OMG/K,K)'; 
U = exp(-j*kron(omg,t)); 
F = (N-1)/8000/N*U*f; 
F = abs(F);       
[X(1),Y(1)] = maxp(0,2500,omg,F);   %基波的频率和幅度
[X(2),Y(2)] = maxp(2500,5000,omg,F);%二次谐波
[X(3),Y(3)] = maxp(5000,7500,omg,F); %三次谐波
[X(4),Y(4)] = maxp(7500,10000,omg,F); 
[X(5),Y(5)] = maxp(10000,12000,omg,F); 
[X(6),Y(6)] = maxp(12000,14000,omg,F); 
[X(7),Y(7)] = maxp(14000,16000,omg,F);
X = X';
Y = Y';
figure
plot(omg,F); set(gca,'XLim',[0,6000*pi]); xlabel('\omega'); ylabel('F(\omega)'); 

%%(3)
%%自动分析 
Y=audioread('fmt.wav'); 
[head,tail,beat]=vad(Y); %返回每个音的开始和结束及拍数 
result=[head tail beat];
for m=1:length(head)        %提取每个音    
    eval(['y',num2str(m),'=onenote(Y,head(m),tail(m));']); 
end
for m=1:28        %傅里叶分析     
    eval(['F',num2str(m),'=fouriernote(y',num2str(m),');']); 
end
for m=1:28        %识别音调    
    eval(['note',num2str(m),'=hz2note(findf(F',num2str(m),'));' ]); 
end
for m=1:28        %清除多余变量
    eval(['clear F',num2str(m),]);  
    eval(['clear y',num2str(m),]);
end

function note=onenote(s,L,R) %从s中提取L、R两点间的一段数据 
    note=s(L:R); 
end

function F=fouriernote(y) %傅里叶变换
N=length(y); 
t=linspace(0,(N-1)/8000,N); 
f=y; OMG=4000*pi;
K=4000;
omg=linspace(0,OMG-OMG/K,K)'; 
U=exp(-1j*kron(omg,t)); 
F=(N-1)/8000/N*U*f;
F=abs(F);     %取绝对值 
figure;
hold on, box on;
plot(omg,real(F)); 
set(gca,'XLim',[0,4000*pi]); 
xlabel('\omega');
ylabel('F(\omega)'); 
line([174.61*2*pi 174.61*2*pi], [0,max(F)], 'Color', 'red');  %在最低音和最高音处划线 
line([659.25*2*pi 659.25*2*pi], [0,max(F)], 'Color', 'red'); 
end

function [head,tail,beat] = vad(x)   %自动将音乐分段并分析每个音拍数  
%幅度归一化到[-1,1] 
x = double(x); 
x = x / max(abs(x));
%常数设置
FrameLen = 240; 
FrameInc = 80; 
status  = 0;             %初始状态为非乐音状态  
%计算短时能量 
amp = sum(abs(enframe(filter([1 -0.9375], 1, x), FrameLen,FrameInc)), 2);  
%开始端点检测 
p = 1;           %标记乐音序号 
ampmin=5;           %初始门限 
ampmax=0;          %记录该音最大幅值 
for n=1:length(amp)    
    switch status    
        case 0                 % 0=非乐音状态       
            if amp(n) > (ampmin+2)          %大于最低值          
                if ampmax < amp(n)         
                    %更新ampmax              
                    ampmax = amp(n);          
                end
                head(p) = n;        
                %记录始端位置         
                status  = 1;         
                %进入乐音状态       
            else
                status  = 0;         
                %保持非乐音状态          
                if ampmin > amp(n)    
                    %更新ampmin        
                    ampmin = amp(n);   
                end
            end
        case 1     
            % 1=乐音状态      
            if ampmax < amp(n)   
                %更新ampmax并判断下一个点        
                ampmax = amp(n);    
            end
            if amp(n) < ampmax/2   
                %幅度小于最大值一半判定结束     
                tail(p) = n;       
                %记录末端位置        
                p=p+1;            
                %序号+1       
                status=0;       
                %进入非乐音状态     
                ampmax=0;         
                %重置ampmax       
                ampmin=amp(n);         
            end
    end
end
subplot(211) 
plot(x)             
%音乐图像 
axis([1 length(x) -1 1]) 
ylabel('Speech');
for n=1:length(head)    
    %红线为始端，黄线为末端    
    line([head(n)*FrameInc head(n)*FrameInc], [-1 1], 'Color', 'red');    
    line([tail(n)*FrameInc tail(n)*FrameInc], [-1 1], 'Color', 'yellow');
end
subplot(212) 
plot(amp);       
%短时平均能量图像
axis([1 length(amp) 0 max(amp)])
ylabel('Energy');
for n=1:length(head)      
    %红线为始端，黄线为末端   
    line([head(n) head(n)], [min(amp),max(amp)], 'Color', 'red');   
    line([tail(n) tail(n)], [min(amp),max(amp)], 'Color', 'yellow'); 
end
head=(head*80)'; 
tail=(tail*80)'; 
t=zeros(length(head));       
%节拍判断
for m=1:length(head)-1  
    t(m)=head(m+1)-head(m);     
    %相邻节拍的始端间距    
    if t(m)<=2800         
        beat(m)=0.5;      
        %半拍    
    elseif t(m)>2800&&t(m)<=5600   
        beat(m)=1;         
        %一拍    
    elseif t(m)>5600&&t(m)<=11000   
        beat(m)=2;        
        %两拍     
    elseif t(m)>11000&&t(m)<=16000   
        beat(m)=3;         
        %三拍     
    elseif t(m)>=16000 
        beat(m)=4;     
        %四拍    
    end
end
beat(m+1)=0;%最末一拍无法判断，标0
beat=beat';
end

function f=findf(F) %找到各段基波频率
[~,f]=max(F(360:1361)); 
if (F(round((f+360)/2))>(F(360+f)*3/7)&&(f>360))  %判断是否为谐波    
    f=(f+360)/2-360;
end
f=(f-1+360)/2;
end 
 
function note=hz2note(f) %频率转为音调
if f>=169&&f<179.61     
    note='F'; 
elseif f>=179.61&&f<190.5     
    note='bG';  
elseif f>=190.5&&f<201.7    
    note='G'; 
elseif f>=201.7&&f<213.8     
    note='bA'; 
elseif f>=213.8&&f<226.5 
    note='A'; 
elseif f>=226.5&&f<240     
    note='bB'; 
elseif f>=240&&f<254.2     
    note='B'; 
elseif f>=254.2&&f<269.4     
    note='C1'; 
elseif f>=269.4&&f<285.4     
    note='bD1'; 
elseif f>=285.4&&f<302.4     
    note='D1'; 
elseif f>=302.4&&f<320.4     
    note='bE1'; 
elseif f>=320.4&&f<339.4     
    note='E1'; 
elseif f>=339.4&&f<359.6     
    note='F1'; 
elseif f>=359.6&&f<381     
    note='bG1'; 
elseif f>=381&&f<403.65    
    note='G1'; 
elseif f>=403.65&&f<427.6     
    note='bA1'; 
elseif f>=427.6&&f<453.1    
    note='A1'; 
elseif f>=453.1&&f<480    
    note='bB1'; 
elseif f>=480&&f<508.6     
    note='B1';
elseif f>=508.6&&f<538.8     
    note='C2'; 
elseif f>=538.8&&f<570.8   
    note='bD2'; 
elseif f>=570.8&&f<604.8    
    note='D2'; 
elseif f>=604.8&&f<640.75    
    note='bE2'; 
elseif f>=640.75&&f<=680    
    note='E2';   
end
end

function [X,Y]=maxp(L,R,omg,F)   %返回[L,R]区间内的F取最大值时的频率X和幅度Y
[Y,x]=max(F(omg>L&omg<R)); 
z=omg(omg>L&omg<R); 
X=z(x)/2/pi;    
end