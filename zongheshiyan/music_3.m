%%3基于傅里叶级数/变换的合成音乐
%(1)
t1=linspace(0,0.25-1/8000,2000)';  %修正8分音符包络 
set1=ones(2000,1); 
set1(t1<0.01)=100*t1(t1<0.01); 
set1(t1>0.01)=exp(-10*(t1(t1>0.01)-0.01)); 
figure
plot(set1),title('修正后的包络形状')
t2=linspace(0,0.5-1/8000,4000)';   %修正4分音符包络
set2=ones(4000,1); 
set2(t2<0.01)=100*t1(t2<0.01); 
set2(t2>0.01)=exp(-4.8*(t2(t2>0.01)-0.01)); 
y0=zeros(4000,1); 
y1=set2.*note4a(261.63);         %加入谐波后的4分音符 
y2=set1.*note8a(261.63);         %加入谐波后的8分音符 
y3=set1.*note8a(293.66); 
y4=set2.*note4a(196); 
y5=set2.*note4a(174.61); 
y6=set1.*note8a(174.61); 
y7=set1.*note8a(146.83); 
y8=set2.*note4a(196); 
y=[y1;y2;y3;y4;y0;y5;y6;y7;y8;y0]; 
figure
subplot(2,1,1),plot(y),title('(2)音乐波形')
sound(y,8000) 

%(2)
y1=set2.*note4b(261.63);         %加入谐波后的4分音符 
y2=set1.*note8b(261.63);         %加入谐波后的8分音符 
y3=set1.*note8b(293.66); 
y4=set2.*note4b(196); 
y5=set2.*note4b(174.61); 
y6=set1.*note8b(174.61); 
y7=set1.*note8b(146.83); 
y8=set2.*note4b(196); 
y=[y1;y2;y3;y4;y0;y5;y6;y7;y8;y0]; 
subplot(2,1,2),plot(y),title('(3)音乐波形')
sound(y,8000) 

function note=note4a(x)   %加谐波后的4分音符函数 x为频率 
t=linspace(0,0.5-1/4000,4000)'; 
note=0.0082*sin(x*2*pi*t)+0.0120*sin(2*x*2*pi*t)+0.0079*sin(3*x*2*pi*t)+0.0091*sin(4*x*2*pi*t)+0.0004*sin(5*x*2*pi*t)+0.0009*sin(6*x*2*pi*t)+0.0030*sin(7*x*2*pi*t);   
end

function note=note8a(x)        %加谐波后的8分音符函数 x为频率 
t=linspace(0,0.25-1/2000,2000)'; 
note=0.0082*sin(x*2*pi*t)+0.0120*sin(2*x*2*pi*t)+0.0079*sin(3*x*2*pi*t)+0.0091*sin(4*x*2*pi*t)+0.0004*sin(5*x*2*pi*t)+0.0009*sin(6*x*2*pi*t)+0.0030*sin(7*x*2*pi*t);  
end

function note=note4b(x)     %加谐波后的4分音符函数 x为频率 (不同频率添加不同谐波分量)
t=linspace(0,0.5-1/4000,4000)'; 
if x==261.63     
    note=1*sin(x*2*pi*t)+0.5354*sin(2*x*2*pi*t)+0.2865*sin(3*x*2*pi*t); 
elseif x==196      
    note=1*sin(x*2*pi*t)+0.5296*sin(2*x*2*pi*t)+0.3839*sin(3*x*2*pi*t);
elseif x==174.61       
    note=1*sin(x*2*pi*t)+0.5296*sin(2*x*2*pi*t)+0.3839*sin(3*x*2*pi*t);
end 
end
 
function note=note8b(x)        %加谐波后的8分音符函数x为频率 (不同频率添加不同谐波分量)
t=linspace(0,0.25-1/2000,2000)'; 
if x==261.63   
    note=1*sin(x*2*pi*t)+0.5354*sin(2*x*2*pi*t)+0.2865*sin(3*x*2*pi*t); 
elseif x==293.66      
    note=1*sin(x*2*pi*t)+1.1121*sin(2*x*2*pi*t)+0.2280*sin(3*x*2*pi*t);
elseif x==174.61
    note=1*sin(x*2*pi*t)+0.5296*sin(2*x*2*pi*t)+0.3839*sin(3*x*2*pi*t);
elseif x==146.83     
    note=1*sin(x*2*pi*t)+0.5296*sin(2*x*2*pi*t)+0.3839*sin(3*x*2*pi*t);
end
end
 
 