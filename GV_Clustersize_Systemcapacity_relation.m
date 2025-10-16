  clear all; 
  close all;
  
  % Determination of cluster size with i and j 
    N_mat = zeros(10,10); 
    D_mat = zeros(10,10);
    for i=1:10
        for j=1:10
            N_mat(i,j) = i^2 + j^2 + i*j;
            D_mat = sqrt(N_mat);
               
            N_temp = i^2 + j^2 + i*j;
            D_temp = sqrt(N_temp);
         endfor
     endfor
     
     figure
     % Generic plot for variation of inter-cluster distance with N 
     for i=1:10
         D_temp(1,i) = sqrt(N_mat(1,i));
         Q_temp(1,i) = sqrt(3)*D_temp(1,i);
     endfor
       
     plot(N_mat(1,:), D_temp, Q_temp,'--', 'LineWidth', 2);
     title('Cluster size (N) Vs Inter-cluster co-channel cell distance(D) and Co-Channel reuse ratio (Q)')
     legend({'D value','Q value'})
     xlabel('Cluster Size N')
     grid on
     
     
     Prompt= 'Enter the value of Inter-cluster co-channel cell distance(D) mtr:';
     D = input(Prompt)
          
     Prompt= 'Enter the value cell radius (R) mtr:';
     r = input(Prompt)
     
     Prompt= 'Enter the value of path loss exponent (n):';
     n = input(Prompt)
     
     Prompt= 'Enter the number of co-channel interfering cells (i_o)):';
     i_0 = input(Prompt)
     
     % Calculation of approximate S/I ratio
     SI_Ratio_aprox = ((D/r)^n)/i_0;
     
     % Calculation of actual S/I ratio
     SI_Ratio_actual = ((r^(-4))/((2*(D-r)^(-4)) + (2*(D+r)^(-4)) + (2*(D)^(-4))));
     
     figure 
     bar(SI_Ratio_aprox,SI_Ratio_actual)
      
     XTick = [1 2];
     yy = [SI_Ratio_actual SI_Ratio_aprox ];
     bar(yy)
     XTickLabel={'S/I worst case';'S/I approx'};
     set(gca, 'XTickLabel', XTickLabel);
     title('Calculation of S/I ratio')
     ylabel('Signal to Interference Ratio (dB)')

     disp('Approx. value of S/I is:')
     disp(SI_Ratio_aprox)
     
     disp('Worst case value of S/I is:')
     disp(SI_Ratio_actual)
     