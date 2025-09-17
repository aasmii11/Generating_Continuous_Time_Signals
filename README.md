# Task 1: Continuous-Time Signals

This project demonstrates six basic continuous-time signals using MATLAB.  
Each signal is plotted and saved as a figure.

---

## 1. Unit Impulse δ(t)
- Definition: δ(t) = 0 for all t ≠ 0, and "infinite" at t=0 with total area 1.  
- Approximation in MATLAB: represented as a single spike at t=0.  
![Unit Impulse](figures/impulse_signal.png)

---

## 2. Unit Step u(t)
- Definition:  
  u(t) = 0 for t < 0,  
  u(t) = 1 for t ≥ 0.  
- Acts like a switch that turns a signal "on" at t=0.  
![Unit Step](figures/unit_step.png)

---

## 3. Unit Ramp r(t)
- Definition:  
  r(t) = 0 for t < 0,  
  r(t) = t for t ≥ 0.  
- A tilted version of the step; grows linearly with time.  
![Unit Ramp](figures/unit_ramp.png)

---

## 4. Exponential Signal e<sup>at</sup>
- General form: x(t) = e<sup>at</sup>.  
  - If a > 0 → signal grows.  
  - If a < 0 → signal decays.  
- Example shown: a = -0.5 (decaying exponential).  
![Exponential Signal](figures/exponential_signal.png)

---

## 5. Signum Function sgn(t)
- Definition:  
  sgn(t) = -1 for t < 0,  
  sgn(t) = 0 for t = 0,  
  sgn(t) = +1 for t > 0.  
- Indicates the sign of time.  
![Signum Signal](figures/signum_signal.png)

---

## 6. Sinc Function sinc(t)
- Definition: sinc(t) = sin(πt) / (πt), with sinc(0) = 1.  
- Central peak at t=0 with oscillating side lobes.  
- Fundamental in Fourier analysis and sampling theory.  
![Sinc Function](figures/sinc_signal.png)

---

## Notes
- All signals use the common time axis `t = -10:0.01:10`.  
- Figures were saved automatically from MATLAB using:  
  ```matlab
  exportgraphics(gcf, 'figures/filename.png','Resolution',300);

