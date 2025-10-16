% Define parameters for the sine wave
amplitude = 1;          % Amplitude of the sine wave
frequency = 2;          % Frequency of the sine wave (in Hz)
duration = 2;           % Duration of the sine wave (in seconds)
sampling_rate = 1000;  % Sampling rate (samples per second)

% Generate time vector
t = linspace(0, duration, duration * sampling_rate);

% Generate the sine wave
y = amplitude * sin(2 * pi * frequency * t);

% Create a figure
figure;

% Plot the sine wave
plot(t, y, 'b', 'LineWidth', 2); % 'b' for blue line, adjust LineWidth as needed

% Fill the bottom portion with color (e.g., light blue)
hold on;
x_fill = [t, fliplr(t)]; % Create a closed polygon for filling
y_fill = [y, zeros(size(y))]; % Fill down to zero
fill(x_fill, y_fill, 'c'); % 'c' for cyan color, adjust color as needed

% Customize plot appearance
xlabel('Time (s)');
ylabel('Amplitude');
title('Sine Wave with Filled Bottom');
grid on;

% Adjust axis limits if needed
% xlim([0, duration]);
% ylim([-amplitude, amplitude]);

% Show legend
legend({'Sine Wave', 'Filled Area'}, 'Location', 'Best');

% Optionally save the plot as an image
% saveas(gcf, 'sine_wave_with_fill.png');