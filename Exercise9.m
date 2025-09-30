clc;
clear all;
close all;
t=0:1/100:10;
x=sin(2*pi*15*t)+sin(2*pi*40*t);
n=512;
y=fft(x,n);
m=abs(y);
m(m<1e-6)=0;
p=unwrap(angle(y));
f=(0:n-1)*100/n;

subplot(2,1,1);
plot(f,m);
grid on;
title('Magnitude');

xlabel('Frequency (Hz)');
ylabel('Magnitude');

ax=gca;
ax.XTick= [15 40 60 85];
subplot (2,1,2);
plot (f, p*180/pi);
grid on;
title('Phase');

xlabel('Frequency (Hz)');
ylabel('Phase (degrees)');
ax=gca;
ax.XTick= [15 40 60 85];