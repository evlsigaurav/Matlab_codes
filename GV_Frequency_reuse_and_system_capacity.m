clear all; 
close all;
    
% Prompt user to enter input parameters
  Prompt= 'Enter the total spectrum available(S) in KHz:';
  S = input(Prompt)
    
  Prompt= 'Enter the cluster size (N):';
  N = input(Prompt)
  
  Prompt= 'Enter the bandwidth per channel in KHz: ';
  ch_bw = input(Prompt)
 
 
  disp('============== Result =====================') 
% Calculate the available bandwidth per cell
  k = S/N;
  disp('The spectrum available per cell (k) in KHz is: ')
  disp(k)

% Calculate the number of channels possible per cell  
  No_ch = floor(k/ch_bw);
  disp('Total number of channels per cell is:')
  disp(No_ch)
  disp('============== Result =====================') 
  