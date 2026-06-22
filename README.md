# Non-Stationary Signal Analysis & STFT Resolution Trade-Offs

This repository evaluates the spectral properties of **Non-Stationary Signals**—specifically focusing on signals whose frequency localized components vary dynamically over time—using MATLAB's built-in acoustic chirp vector.

## Core DSP Principles Demonstrated
* **Time-Domain Visualization:** Evaluating raw acoustic pressure variations and envelope behavior across a $1.6\text{s}$ window.
* **Frequency-Domain Analysis (FFT):** Observing global spectrum peaks via Fast Fourier Transform to isolate structural bands between $2.5\text{ kHz}$ and $3.5\text{ kHz}$.
* **Time-Frequency Resolution (STFT):** Validating the **Heisenberg Uncertainty Principle** inside signal structures by modulating sliding window parameters.

## Resolution Trade-Off Analysis
* **Short Window (64 samples):** Optimizes **Time Resolution**. The exact onset of distinct pulse bursts is highly localized, but introduces heavy spectral leakage/blurring along the frequency axis.
* **Long Window (512 samples):** Optimizes **Frequency Resolution**. Provides highly accurate monitoring of the downward frequency sweep profile while introducing transient time smearing.

## Repository Contents
* `non_stationary.m` - Baseline discrete math function handling system shifting, folding, compression, and expansion parameters.
* `non_stationary_analysis.m` - Executable analysis script managing signal loading, fast Fourier transforms, and spectrogram plotting.

## Empirical Metrics & Visual Output

### 1. Time-Domain Profile
Displays the acoustic energy distribution across the recording length:
![Time Domain]<img width="886" height="608" alt="time domain" src="https://github.com/user-attachments/assets/9ebe0518-5f24-4508-9da5-dd53847d1b67" />


### 2. Global Frequency Spectrum (FFT)
Details the continuous magnitude representation of structural frequency bands:
![Frequency Domain]<img width="897" height="614" alt="freq domain" src="https://github.com/user-attachments/assets/b7dbc55c-665c-4713-9585-263603651019" />


### 3. Short-Time Fourier Transform Spectrograms
Visually proves the fundamental resolution constraints when mapping joint time-frequency profiles:
![Spectrogram Comparison]<img width="973" height="671" alt="spectogram" src="https://github.com/user-attachments/assets/bf351eab-28b4-4278-a8f9-a848dfe3eee6" />
