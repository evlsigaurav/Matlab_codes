clear all; 
close all;
  
% Enter the user inputs
  Prompt= 'Enter the worst case S/I value in dB (enter any S/I threshold value between 5 to 25 dB):';
  S = input(Prompt)
  S=10^(S/10); % Converting power from dB to Watts
  
  Prompt= 'Enter the value of the path-loss exponent n (choose any value between 2-5.15):';
  n = input(Prompt)
  
  N = [1 3 7 12 13 19 21]; % Possible cluster sizes in increasing order
  i0_1 = 6; % No. of interferers for case-1: Omni-directional antenna
  i0_2 = 2; % No. of interferers for case-2: tri-sectored antenna
  i0_3 = 1; % No. of interferers for case-3: six-sectored antenna
  
% Initialization of variables
  N1 = 0;
  N2 = 0;
  N3 = 0;
  
% Calculation of approximate S/I ratio
  for i = 1:7
      SIR_Case1 = ((sqrt(3*N(1,i)))^n)/i0_1;
      SIR_Case2 = ((sqrt(3*N(1,i)))^n)/i0_2;
      SIR_Case3 = ((sqrt(3*N(1,i)))^n)/i0_3;
      
      SIR_Case1_Mat(1,i) = SIR_Case1;
      SIR_Case2_Mat(1,i) = SIR_Case2;
      SIR_Case3_Mat(1,i) = SIR_Case3;
          
      if N1 >= 0 && SIR_Case1 <= S
        N1 = N(1,i+1);
      end
      if N2 >= 0 && SIR_Case2 <= S
        N2 = N(1,i+1);
      end
      if N3 >= 0 && SIR_Case3 <= S
        N3 = N(1,i+1);
      end
  end
  
  plot(N(1,:),SIR_Case1_Mat(1,:))
  hold on
  plot(N(1,:),SIR_Case2_Mat(1,:))
  hold on
  plot(N(1,:),SIR_Case3_Mat(1,:))
  grid on
  xlabel('Cluster size (N)');
  ylabel('S/I values')
  legend('S/I no sectoring','S/I 3-sectoring','S/I 6-sectoring')
  hold on
  
  
  disp('=================== Results =======================') 
  disp('The maximum cluster size that is possible using an omni-directional antenna is (N1):')
  disp(N1)

  disp('The maximum cluster size that is possible using a tri-sectored antenna is (N2):')
  disp(N2)

  disp('The maximum cluster size that is possible using a six-sectored antenna is (N3):')
  disp(N3)
  
  disp('Capacity improvement using tri-sectored antenna')
  disp(N1/N2)
  disp('Capacity improvement using six-sectored antenna')
  disp(N1/N3)
  disp('=================== Results =======================')