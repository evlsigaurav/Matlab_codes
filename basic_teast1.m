%CODE

OI = imread('cameraman.tif')
figure
imshow(OI)
title('OImg');
% Set MSB
MSB = bitget(OI, 8);
LSBs = OI - MSB;
% Subtract from original
%LSB = double(OI) - double(MSB);
% Display it.
figure;
imshow(LSBs);
title('LSBs');
%divide into 4*4 blocks 
MSB = im2double(MSB);
[M,N] = size(MSB);
nx = 4 ; ny = 4 ;
%m = M/nx ; n = M/ny ;
L = size (MSB) ./ [nx ny];
T = mat2cell (MSB, repmat (nx, L(1), 1), repmat (ny, L (2), 1));
S = cellfun(@svd, T, 'UniformOutput', false);
S1 = S;
t = 0;
for i = 1:64
     for p = 1:64
         [m,n] = size(S1{i,p}); 
         for j = 1:m
             for k = 1:n              
                 S1{i,p}(2: end, :)=0; S1{i,p}(: ,2:end)=0;                                
                         t = t + S1{i,p}(1,1);                
             end
         end 
     end
end
% QR code 
message = vertcat(t);
qr1 = qrcode_gen(message); % Returns a matrix
figure;
colormap(gray);
imagesc(qr1);
axis image;
title('QR code');
pause;
% resize authentication data
qr = imresize(qr1, [256 256]);
% adding LSB to authentication data
qr = uint8(qr);
%MSB = im2double(MSB);
AI = qr + LSBs;
figure
colormap(gray);
imshow(AI);
axis image;
title('Authenticated image');
imwrite(AI,'F:\dataset\result image\AIcameraman.tif');
%OI = im2double(OI);
MSE = sum(sum((OI-AI).^2))/(M*N);
% now find the psnr, as peak=255
PSNR = 10*log10(255*255/MSE);
%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%
% AIMSBs
AIMSB = bitget(AI,8);
AILSBs = AI - AIMSB;
figure
imshow(AIMSB)
title('AIMSB');
pause;
% Subtract from original
%AILSB = double(AI) - double(AIMSBs);
figure
imshow(AILSBs)
title('AILSBs');
pause;
%%%%%%%%%%%%%%%%%%%%
Q = AI - AILSBs
%Q = im2double(Q)
%A = sum(AIMSBs)
%B = sum(A)
%qrcode = qrcode_gen(B); % Returns a matrix
figure;
colormap(gray);
imagesc(Q);
axis image;
title('extracted QR code');  
%pause;
au1 = decode_qr(Q);
au1 = str2double(au1);
% divide into 4*4 blocks 
AIMSB = im2double(AIMSB);
[A,B] = size(AIMSB) ;
ax = 4 ; ay = 4 ;
%m = M/nx ; n = M/ny ;
Z = size (AIMSB) ./ [ax ay];
Y = mat2cell (AIMSB, repmat (ax, Z(1), 1), repmat (ay, Z(2), 1));
X = cellfun(@svd, Y, 'UniformOutput', false);
X1 = X;
r = 0;
for e = 1:64
     for f = 1:64
         [m1,n1] = size(X1{e,f}); 
         for g = 1:m1
             for h = 1:n1
                 X1{e,f}(2: end, :)=0; X1{e,f}(: ,2:end)=0;  
                         r = r + X1{e,f}(1,1); 
             end
         end 
     end
end
au2 = r;
 
 
 
 


