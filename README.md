# Continuous-Time Signal Plots in MATLAB

This repository contains a single MATLAB script that generates **six classic continuous-time signals**:

1. **Unit impulse** `δ(t)` – approximated with a narrow Gaussian  
2. **Unit step** `u(t)`  
3. **Unit ramp** `r(t) = t·u(t)`  
4. **Exponential decay** `exp(−|t|)`  
5. **Sinc function** `sinc(t) = sin(πt)/(πt)` (two views: full and zoomed)

The script creates **two figures** that match the layout shown in the screenshots.

---

## Sample Plots

### Figure 1 – All signals (3×2 layout)

![Unit Ramp](Screenshot_8.png)

*Top row:* impulse, step  
*Middle row:* ramp, exponential  
*Bottom row (full width):* sinc function

---

### Figure 2 – Zoomed sinc function

![Unit Ramp](Screenshot_9.png)

---

## Requirements

- **MATLAB** R2016b or newer (tested up to R2025a)
- No additional toolboxes required

---

## How to Run

1. **Clone the repository**

   ```bash
   git clone https://github.com/your-username/continuous-time-signals.git
   cd continuous-time-signals
