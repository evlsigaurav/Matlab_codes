% Comparison of STFT and S-transform
clc;
close all;
clear all;
%% Signal
fs=1024;%Sampling frequency
t=0:1/fs:1-1/fs;%time instants
N=length(t);%length of the signal
s=zeros(1,N);
s(1:fix(N/2))=cos(2*pi*t(1:fix(N/2))*100);
s(fix(N/2)+1:end)=cos(2*pi*t(fix(N/2)+1:end)*300);
s(fix(N/4):fix(N/4)+10)=s(fix(N/4):fix(N/4)+10)+cos(2*pi*t(fix(N/4):fix(N/4)+10)*400);
figure
subplot(2,2,1)
plot(1:N,s)% ploting of fft of the signal
xlabel('Time'),ylabel('Amplitude');
xlim([1 N]);
title('Time series')


%% Fourier transform of the signal
h=fft(s);%fft of the signal
subplot(2,2,2)
plot(1:fs/2,abs(h(1:fs/2)))% ploting of fft of the signal
xlabel('Frequency'),ylabel('Amplitude');
xlim([1 fs/2]);
title('Fourier Transform')
%% Short-time Fourier transform of the signal
t1=1:N;
win_length=35;
win_length=win_length+1-rem(win_length,2);%length of the window used (odd); 
win=rectwin(win_length);% Gaussian window 
[STFT,tt,f]=tfrstft(s',t1,N,win);% STFT
subplot(2,2,3)
imagesc(t1,f(end/2:end).*fs,abs(STFT(end/2:end,1:end)));colormap(jet(256));
xlabel('Time'),ylabel('Frequency');
title('Amplitude Spectrum of STFT')
set(gca,'YDir','normal');
%% Continous Wavelet Transform (Requires MATLAB 2019)
 %[S,f]=cwt(s);% CWT of the signal
 %figure
%pcolor(t,f*fs,abs(S(1:end,1:end)))
 %xlabel('Time'),ylabel('Frequency');colormap(jet(256));
% title('Continous Wavelet transform')
 %shading interp
 %set(gca,'YDir','normal');
%% Stockwell transform
[S,t,f]=st(s);% Stockwell transform of the signal
subplot(2,2,4)
imagesc(t,f*fs,abs(S(1:end,1:end)));xlabel('Time'),ylabel('Frequency');colormap(jet(256));
title('Amplitude Spectrum of ST')
set(gca,'YDir','normal');