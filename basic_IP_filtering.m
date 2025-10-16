close all; clear; clc

img = imread('cameraman.tif');
subplot(3,3,1);imshow(img);title('Original Image'); 
h = fspecial('average',[5 5]);
average_image = imfilter(img,h);
subplot(3,3,2);imshow(average_image);title('Average Filtered Image');

h1 = fspecial('laplacian',0.2);
laplacian_image = imfilter(img,h1);
subplot(3,3,3);imshow(laplacian_image);title('Laplacian Filtered Image');

h2 = fspecial('gaussian', 5, 0.5);
gaussian_image = imfilter(img,h2);
subplot(3,3,4);imshow(gaussian_image);title('Gaussian Filtered Image');
h3 = fspecial('unsharp', 0.25);
unsharp_image = imfilter(img,h3);
subplot(3,3,5);imshow(unsharp_image);title('Unsharp Filtered Image');
h4 = fspecial('sobel');
sobel_image = imfilter(img,h4);
subplot(3,3,6);imshow(sobel_image);title('Sobel Filtered Image');