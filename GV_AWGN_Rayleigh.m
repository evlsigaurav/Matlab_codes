% BER Performance of BPSK in AWGN, Rayleigh and Rician: Theoretical and simulation 
%--RB05.12.2018----

close all;
clear all;
clc;
%  BER of BPSK for AWGN channel (from theoretical formula)
pe=zeros(1,11);
for ratio=0:10
ebno=10^(ratio/10);
pe(ratio+1)=.5*erfc(sqrt(ebno));
end
semilogy(pe);
grid;
title('BER Performance')
xlabel('SNR in dB') 
ylabel('BER')
hold on;

%simulation of BER signal In AWGN 

d=randsrc(1,1000000);   % generate a sequence of data bit (NRZ form)
x=complex(d,zeros(1,length(d))); %complex baseband signal
pro_error=zeros(1,11);
y=zeros(1,length(d)); 
for count=0:10 
    hits=0;
    yr=awgn(x,count,'measured'); %  noisy received signal
    for i=1:length(yr)
    if real(yr(i))>0        % demodulation
        y(i)=1;
    else
        y(i)=-1;
    end
end

for i=1:length(x)           %error calculation
    if (d(i)*y(i))<0 
        hits=hits+1; 
    end
end

pro_error(count+1)=hits/length(x); 
end
plot(pro_error,'gd')

% Simulation of BER in Raylegh fading
pro_error_rl=zeros(1,11);
t1=randn(1,length(d));
t2=randn(1,length(d));
z=complex(t1,t2);   % complex Gaussian channel coefficients
yf=x.*z;

y1=zeros(1,length(d));
for count1=0:10 
    hits=0;
    yrf=awgn(yf,count1,'measured'); %Noisy faded received sigaal
    
    ypf=yrf.*exp(-j*angle(z));   %phase compensation
    
    for i=1:length(yrf)    % demodulation
    if real(ypf(i))>0
        y1(i)=1;
    else
        y1(i)=-1;
    end
    
    end
 
    

for i=1:length(d)         %error calculation
    if (d(i)*y1(i))<0 
        hits=hits+1; 
    end
end

pro_error_rl(count1+1)=hits/length(x); 
end
plot(pro_error_rl,'r')

%Flat Rayleigh fading theoretical BER

pet=zeros(1,11);
for ratiot=0:10

ebnot=10^(ratiot/10);
pet(ratiot+1)=.5*(1-sqrt(ebnot/(ebnot+1)));
end
plot (pet, 'bd')

legend('Agwn theory', 'AWGN Simu', 'Raylegh sim', 'Rayleigh theory');
hold off;
