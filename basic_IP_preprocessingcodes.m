%combined all
 
clc
close all 
[filename, pathname] = uigetfile({'*.*';'*.bmp';'*.jpg';'*.gif'}, 'Pick a Leaf Image File');
a = imread([pathname,filename]); 
I=rgb2gray(a); 
      idx=find(I==255);
      [B,A]=ind2sub(size(I),idx);
      ImgVectorrgb = a(:);
      ImgVectorgray = I(:);
      [r,c]=size(I);
      [R,G,B]=size(a);
      Backgray = reshape(ImgVectorgray,[r,c]);
      Backcolor = reshape(ImgVectorrgb,[R,G,B]);
     % figure; imshow(I);
     % figure; imshow(Backgray);
      %figure; imshow(Backcolor);
j = rgb2gray(a);
level = graythresh(j);
BW = imbinarize(j,level);
%figure,imshowpair(j,BW,'montage');//binarized
 
r = imresize(a,[255,255]);
figure,imshow(r);
b=imsharpen(r,'Radius',4,'Amount',4);
%figure,imshow(b); //sharpened image
m = b*(1.5);
%figure,imshow(m); title('Scaled');//scaled
y=rgb2gray(m);
x=edge(y,'sobel');
%figure,imshow(x); title('Sobel Image');
ca=edge(y,'canny');
%figure,imshow(ca); title('Canny Image');
p=edge(y,'prewitt');
%figure,imshow(p); title('Prewitt Image');
[rows, columns, numberOfColorBands] = size(a);
% Extract the individual red, green, and blue color channels.
redChannel = a(:, :, 1);
greenChannel = a(:, :, 2);
blueChannel = a(:, :, 3);
z=rgb2hsv(a);
hueChannel=z(:, :, 1);
saturationChannel=z(:, :, 2);
valueChannel=z(:, :, 3);
% Display
subplot(5, 4, 1);
imshow(a, []);
title('ORIGINAL INPUT Image');
subplot(5, 4, 2);
imshow(redChannel, []);
title('Red Channel Image');
subplot(5, 4, 3);
imshow(greenChannel, []);
title('Green Channel Image');
subplot(5, 4, 4);
imshow(blueChannel, []);
title('Blue Channel Image');
 
subplot(5, 4, 5);
imshow(j, []);
title('GRAYSCALE Image');
 
subplot(5, 4, 6);
imshow(hueChannel, []);
title('hueChannel Image');
 
subplot(5, 4, 7);
imshow(saturationChannel, []);
title('Saturation Channel Image');
 
subplot(5, 4, 8);
imshow(valueChannel, []);
title('Value Channel Image');
 
% Get a mask based on the green threshold
greenThreshold = 70; % change wrt image...
mask = greenChannel < greenThreshold;
subplot(5,4,9);
imshow(mask, []);
title('Mask Image');
maskedRed = redChannel; % Initialize
maskedGreen = greenChannel; % Initialize
maskedBlue = blueChannel; % Initialize
% Mask 
maskedRed(mask) = 0; % Initialize
maskedGreen(mask) = 255; % Initialize
maskedBlue(mask) = 0; % Initialize
maskedRgbImage = cat(3, maskedRed, maskedGreen, maskedBlue);

subplot(5,4,11);
imhist(a,256);
title('Histogram of original image')
 
j=histeq(a);
subplot(5,4,12);
imshow(j);
title('Histogram equalized image');
 
subplot(5,4,13);
imhist(j,256);
title('Histogram of histogram equalized image')
 
%filterss
b = im2double(a);
[m,n] = size(b);
A = 2;
c = zeros(m,n);
d = zeros(m,n);
e = zeros(m,n);
f = zeros(m,n);
g = zeros(m,n);
h = zeros(m,n);
k = zeros(m,n);
l = zeros(m,n);
for i = 2:m-1
    for j = 2:n-1
        c(i,j) = 1/9*(b(i-1,j-1) + b(i-1,j) + b(i-1,j+1) + b(i,j-1) + b(i,j) + b(i,j+1) + b(i+1,j-1) + b(i+1,j) + b(i+1,j+1));
        d1 = b(i-1:i+1,j-1:j+1);
        d2 = reshape(d1,1,9);
        d3 = sort(d2);
        d4 = median(d3);
        d(i,j) = d4;
        e(i,j) = 1/9*(8*b(i,j) - (b(i-1,j-1) + b(i-1,j) + b(i-1,j+1) + b(i,j-1) + b(i,j+1) + b(i+1,j-1) + b(i+1,j) + b(i+1,j+1)));
        f(i,j) = b(i,j) - c(i,j);
        g(i,j) = (A - 1)*b(i,j) + f(i,j);
        Gx1 = b(i-1,j-1) - b(i,j);
        Gy1 = b(i-1,j) - b(i,j-1);
        h(i,j) = sqrt(Gx1.^2 + Gy1.^2);
        Gx2 = (b(i+1,j-1) + b(i+1,j) + b(i+1,j+1)) - (b(i-1,j-1) + b(i-1,j) + b(i-1,j+1));
        Gy2 = (b(i-1,j+1) + b(i,j+1) + b(i+1,j+1)) - (b(i-1,j-1) + b(i,j-1) + b(i+1,j-1));
        k(i,j) = sqrt(Gx2.^2 + Gy2.^2);
        Gx3 = (b(i+1,j-1) + 2*b(i+1,j) + b(i+1,j+1)) - (b(i-1,j-1) + 2*b(i-1,j) + b(i-1,j+1));
        Gy3 = (b(i-1,j+1) + 2*b(i,j+1) + b(i+1,j+1)) - (b(i-1,j-1) + 2*b(i,j-1) + b(i+1,j-1));
        l(i,j) = sqrt(Gx3.^2 + Gy3.^2);
        
        
    end
end
%imshow(b);title('original image');
subplot(5,4,14);
imshow(c);
title('low pass filtered image (smoothed)');
subplot(5,4,15);
imshow(d);
title('Median Filtered Image');
subplot(5,4,16);
imshow(g);title('High Boost Image');
subplot(5,4,17);
imshow(h);title('Roberts Derivative Filter Image');
subplot(5,4,18);
imshow(k);title('Prewitt Derivative Filter Image');
subplot(5,4,19);
imshow(l);title('Sobel Derivative Filter Image');
 
se=strel('disk',1);
%figure,imshow(I);
erode=imerode(I,se);
subplot(5,4,20);
imshow(erode); title('Eroded Image');
 
gray = rgb2gray(a);
%figure, imshow(gray);
o=nnz(gray)
dpi = get(0, 'ScreenPixelsPerInch');
inches = o ./ dpi;
mm = inches * 2.54;
 
j = rgb2gray(a);
level = graythresh(j);
BW = imbinarize(j,level);
subplot(5,4,10);
imshow(BW); title('Binarized Image');
