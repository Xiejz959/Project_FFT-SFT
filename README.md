# Project_FFT-SFT

MATLAB implementations and numerical experiments accompanying the paper:

**Tracing the Trajectory of Fourier Transforms:  
Algorithmic Innovation and Physical Constraints in the Era of Sparsity**

---

## Description

This repository provides the complete MATLAB code used in the numerical experiments of the accompanying paper.  
The project investigates the evolution of Fourier-based spectral analysis methods—from the classical Fourier Transform (FT), through the Fast Fourier Transform (FFT), to sparsity-aware Sparse Fourier Transform (SFT) techniques—with particular emphasis on the relationship between **algorithmic assumptions and physical signal structure**.

Rather than evaluating algorithms solely by asymptotic complexity, this work focuses on how real-world signal generation mechanisms, such as finite-duration observation and modulation envelopes, affect the practical behavior of FFT and SFT methods.

All simulation results presented in the paper are reproducible using the scripts in this repository.

---

## Paper Summary

The Fourier Transform is a fundamental tool in signal processing and electronic engineering. While FFT enables efficient full-spectrum computation, Sparse Fourier Transform (SFT) methods aim to exploit spectral sparsity to achieve sublinear complexity.

Through controlled numerical experiments based on amplitude-modulated (AM) signals, this project demonstrates that physically realizable signals often exhibit **approximate sparsity** rather than strict sparsity. Finite-duration effects and envelope shaping lead to spectral broadening, which fundamentally alters the performance of sparsity-aware algorithms.

The results show that, in such scenarios, FFT-based analysis provides superior frequency localization stability and physical interpretability, while SFT is most effective under strong sparsity assumptions.

---

## Repository Structure

| Directory | Description |
|-----------|-------------|
| `Code` | Codes for experiment and other figures |
| `Figure` | Output figures used in the paper |
| `Paper` | PDF of the accompanying paper |
| `README.md` | Project overview |

---

## Key Experiment Categories

| Category | Script Folder | Purpose |
|----------|---------------|---------|
| AM signal generation | `Code` | Generate amplitude-modulated signals under different envelopes |
| FFT analysis | `Code` | Perform classical FFT and visualize spectra |
| SFT analysis | `Code` | Apply Sparse Fourier Transform methods |
| Utilities | `Code` | Plotting, window functions, etc. |

---

## Experiment Summary

| Experiment | Input | Output | Notes |
|------------|-------|--------|-------|
| AM Signal | generate_am_signal.m | FFT & SFT spectra | Ideal modulation case |
| Windowed AM | window_functions.m | Windowed spectral outputs | Approximate sparsity effects |
| FFT vs SFT comparison | fft vs sft | Figures in `Figure/` | Evaluates effects of finite-duration |

---

