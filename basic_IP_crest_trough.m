% Step 1: Read the image
image = imread('filltest1.png'); % Replace 'your_image.jpg' with your image file path

% Step 2: Convert the image to grayscale
if size(image, 3) == 3
    gray_image = rgb2gray(image);
else
    gray_image = image;
end

% Step 3: Compute the 2D Fourier Transform
fft_image = fft2(double(gray_image));

% Step 4: Find the magnitude spectrum
magnitude_spectrum = abs(fft_image);

% Step 5: Identify the locations of the crest and trough
[max_val, max_idx] = max(magnitude_spectrum(:));
[min_val, min_idx] = min(magnitude_spectrum(:));

[row_max, col_max] = ind2sub(size(magnitude_spectrum), max_idx);
[row_min, col_min] = ind2sub(size(magnitude_spectrum), min_idx);

% Step 6: Display the original image with crest and trough marked
figure;
imshow(gray_image);
title('Original Image');
hold on;

% Mark the crest with a red circle
plot(col_max, row_max, 'ro', 'MarkerSize', 10, 'LineWidth', 2);

% Mark the trough with a blue circle
plot(col_min, row_min, 'bo', 'MarkerSize', 10, 'LineWidth', 2);

legend('Crest', 'Trough');
hold off;

% ... (Previous code for reading and processing the image)

% Step 5: Identify the locations of the crest and trough
[max_val, max_idx] = max(magnitude_spectrum(:));
[min_val, min_idx] = min(magnitude_spectrum(:));

[row_max, col_max] = ind2sub(size(magnitude_spectrum), max_idx);
[row_min, col_min] = ind2sub(size(magnitude_spectrum), min_idx);

% Step 6: Display the original image with crest and trough marked
figure;
imshow(gray_image);
title('Original Image');
hold on;

% Mark the crest with a red circle
plot(col_max, row_max, 'ro', 'MarkerSize', 10, 'LineWidth', 2);

% Mark the trough with a blue circle
plot(col_min, row_min, 'bo', 'MarkerSize', 10, 'LineWidth', 2);

% Step 7: Find the pitch (frequency) based on the location of the main peak
% Convert the peak location to spatial frequency (cycles per pixel)
% You may need to adjust this conversion depending on your image scale
spatial_freq_x = col_max / size(gray_image, 2);
spatial_freq_y = row_max / size(gray_image, 1);

% Calculate pitch (frequency) in pixels per cycle
pitch_x = 1 / spatial_freq_x;
pitch_y = 1 / spatial_freq_y;

% Display pitch information
fprintf('Estimated Pitch (X direction): %.2f pixels per cycle\n', pitch_x);
fprintf('Estimated Pitch (Y direction): %.2f pixels per cycle\n', pitch_y);

legend('Crest', 'Trough');
hold off;
