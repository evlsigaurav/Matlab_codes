clc; clear all; close all;
%BPSK modulation with Maximal Ratio Combining in Rayleigh fading channel 
N = 10^5; % number of bits or symbols

ip = rand(1,N)>0.5; % generating 0,1 with equal probability
s = 2*ip-1; % BPSK modulation 0 -> -1; 1 -> 0

Rx =  [1 2];
Eb_N0_dB = [0:30]; % multiple Eb/N0 values

for l = 1:length(Rx)

    for i = 1:length(Eb_N0_dB)

        n = 1/sqrt(2)*[randn(Rx(l),N) + 1i*randn(Rx(l),N)]; % white gaussian noise, 0dB variance
        h = 1/sqrt(2)*[randn(Rx(l),N) + 1i*randn(Rx(l),N)]; % Rayleigh channel

        % Channel and noise Noise addition
        sD = kron_fn(ones(Rx(l),1),s);
        y = h.*sD + 10^(-Eb_N0_dB(i)/20)*n;

        % equalization maximal ratio combining 
        yHat =  sum(conj(h).*y,1)./sum(h.*conj(h),1); 

        % receiver - hard decision decoding
        ipHat = real(yHat)>0;

        % counting the errors
        Error(l,i) = size(find([ip- ipHat]),2);

    end

end

simBer = Error/N; % simulated ber
EbN0 = 10.^(Eb_N0_dB/10);

% for BPSK - from Book 'Digital Comm. over Fading Channel'
theoryBer_Rx1 = 0.5.*(1-1*(1+1./EbN0).^(-0.5)); 
p = 1/2 - 1/2*(1+1./EbN0).^(-1/2);
theoryBer_Rx2 = p.^2.*(1+2*(1-p)); 

figure
semilogy(Eb_N0_dB,theoryBer_Rx1,'bp-',Eb_N0_dB,simBer(1,:),'ro-'...
    ,Eb_N0_dB,theoryBer_Rx2,'kp-',Eb_N0_dB,simBer(2,:),'mo-');
grid on
legend('Rx=1 (theory)', 'Rx=1 (sim)', 'Rx=2 (theory)', 'Rx=2 (sim)');
xlabel('E_b/No, dB');
ylabel('BER');
axis([0 30 10^-5 0.5])


% for BFSK- from Book 'Digital Comm. over Fading Channel'
EbN0 = 10.^(Eb_N0_dB/10);
theoryBer_Rx1_fsk = 0.5.*(1-1*(1+1./(EbN0/2)).^(-0.5)); 
p = 1/2 - 1/2*(1+1./(EbN0/2)).^(-1/2);
theoryBer_Rx2_fsk = p.^2.*(1+2*(1-p)); 

figure
semilogy(Eb_N0_dB,theoryBer_Rx1,'bp-',Eb_N0_dB,theoryBer_Rx1_fsk,'ro-'...
    ,Eb_N0_dB,theoryBer_Rx2,'kp-',Eb_N0_dB,theoryBer_Rx2_fsk,'mo-');
grid on
legend('Rx=1 (BPSK)', 'Rx=1 (BFSK)', 'Rx=2 (BPSK)-MRC', 'Rx=2 (BFSK)-MRC');
xlabel('E_b/No, dB');
ylabel('BER');
axis([0 30 10^-5 0.5])










