clc; 
clear;
close all;

%% 1. Load MATLAB's built-in time-varying audio signal
load chirp; % Loads variables 'y' and 'Fs'
x = y;

% Convert stereo to mono if necessary
if size(x, 2) > 1
    x = x(:, 1);
end

% Create precise time vector
T = length(x) / Fs;
t = linspace(0, T, length(x));

%% 2. Visualize: Figure 1 - Time Domain
figure('Name', 'Figure 1: Time Domain', 'Position', [100, 500, 600, 350]);
plot(t, x, 'Color', [0 0.4470 0.7410], 'LineWidth', 1);
title('Time-Domain Waveform (Bird Chirp)');
xlabel('Time (s)');
ylabel('Amplitude');
xlim([0 T]);
grid on;

%% 3. Visualize: Figure 2 - Frequency Domain (FFT)
N = length(x);
X_fft = fft(x);
frequencies = (0:N-1)*(Fs/N) / 1000; % Convert frequency axis to kHz

% Take one-sided spectrum magnitude
half_N = floor(N/2);
X_magnitude = abs(X_fft(1:half_N)) / N;
freq_axis = frequencies(1:half_N);

figure('Name', 'Figure 2: Frequency Domain', 'Position', [720, 500, 600, 350]);
plot(freq_axis, X_magnitude, 'Color', [0.8500 0.3250 0.0980], 'LineWidth', 1);
title('Frequency-Domain Spectrum (FFT)');
xlabel('Frequency (kHz)');
ylabel('Magnitude');
xlim([0 Fs/2000]); % Dynamic limit up to Nyquist frequency in kHz
grid on;

%% 4. Visualize: Figure 3 - Spectrogram Comparison (STFT Resolution)
figure('Name', 'Figure 3: Spectrogram Comparison', 'Position', [400, 100, 650, 550]);

% Subplot 1: Short Window (High Time Resolution)
subplot(2,1,1);
spectrogram(x, 64, 60, 64, Fs, 'yaxis');
title('Short window (64 samples) — high time resolution');
xlabel('Time (s)'); ylabel('Frequency (kHz)');

% Subplot 2: Long Window (High Frequency Resolution)
subplot(2,1,2);
spectrogram(x, 512, 500, 512, Fs, 'yaxis');
title('Long window (512 samples) — high frequency resolution');
xlabel('Time (s)'); ylabel('Frequency (kHz)');

sgtitle('STFT Uncertainty Principle: time vs frequency resolution', 'FontWeight', 'bold');