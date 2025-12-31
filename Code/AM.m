% AM Signal Time Domain and Frequency Domain
clear; clc; close all;

% Param
fs = 10000;          
T = 0.01;            
t = 0:1/fs:T-1/fs;  

fc = 1000;           
fm = 100;            
m = 0.8;             

% baseband
message = 1 + m * cos(2*pi*fm*t);

% Carrier 
carrier = cos(2*pi*fc*t);

% s(t) = [1 + m*cos(2πfm t)] * cos(2πfc t)
am_signal = message .* carrier;

% Time Domain 
figure;
subplot(2,1,1);
plot(t*1000, am_signal, 'b', 'LineWidth', 1.5);
title('AM Signal Time Domain Waveform');
xlabel('Time (ms)');
ylabel('Amplitude');
grid on;
xlim([0 T*1000]);

% Frequency Domain 
N = length(am_signal);
N_fft = N * 20;                     
Y = fft(am_signal, N_fft);           
mag_Y = abs(Y)/N;                    

f = (0:N_fft-1)*(fs/N_fft);          
mag_Y = mag_Y(1:N_fft/2+1);          
mag_Y(2:end-1) = 2 * mag_Y(2:end-1); 
f = f(1:N_fft/2+1);

subplot(2,1,2);
plot(f, mag_Y, 'r', 'LineWidth', 2);
title('AM Signal Magnitude Spectrum (Single-Sided, Ultra-Smooth)');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
grid on;
xlim([fc - 3*fm, fc + 3*fm]);        

hold on;
peak_positions = [fc-fm, fc, fc+fm];
peak_labels = {'Lower Sideband 900 Hz', 'Carrier 1000 Hz', 'Upper Sideband 1100 Hz'};
for i = 1:length(peak_positions)
    xline(peak_positions(i), '--k', peak_labels{i}, ...
          'LineWidth', 1.2, 'LabelVerticalAlignment', 'bottom', 'FontSize', 10);
end
hold off;

legend('Magnitude Spectrum (Smooth Curve)', 'Lower Sideband', 'Carrier', 'Upper Sideband');