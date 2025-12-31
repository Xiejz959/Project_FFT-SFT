%% Windowed 
clear; clc; close all;

% Signal
fs = 5000;            
N  = 4096;            
t  = (0:N-1)/fs;

fc = 800;             % Carrier 
fm = 80;              % Modulation 
alpha = 0.7;          % Modulation

% Windowed 
w = hann(N).';
m = w .* cos(2*pi*fm*t);
x = (1 + alpha*m) .* cos(2*pi*fc*t);

% FFT
X = fft(x);
f = (-N/2:N/2-1)*(fs/N);
Xmag = abs(fftshift(X));

% SFT
K = 6;
[~, idx] = sort(Xmag, 'descend');
idx = idx(1:K);

SFTmag = zeros(size(Xmag));
SFTmag(idx) = Xmag(idx);

figure;

subplot(3,1,1)
plot(f, Xmag, 'LineWidth', 1.2);
title('FFT Magnitude Spectrum (Windowed AM)');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
grid on;

subplot(3,1,2)
stem(f, SFTmag, 'filled');
title('SFT Magnitude Spectrum (Windowed AM)');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
grid on;

subplot(3,1,3)
plot(f, Xmag, 'LineWidth', 1.2); hold on;
stem(f, SFTmag, 'r', 'filled');
title('FFT vs SFT Comparison (Windowed AM)');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
legend('FFT','SFT');
grid on;
