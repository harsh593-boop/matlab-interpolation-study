# Interpolation and fitting with noisy samples

This standalone numerical exercise compares techniques used in earlier MATLAB practice. A known sine signal lets you measure the effect of noise on linear interpolation, cubic spline interpolation, and a low-degree polynomial fit. The example uses synthetic data and includes no course handouts or solution sets.

Run `compare_methods` from this directory in MATLAB. The script prints root-mean-square errors on a fixed dense grid and writes `interpolation_comparison.png`. It checks that both interpolants pass through the observations and that the spline reproduces the interpolated constant function.

The errors describe this one signal and sampling scheme. Changing the noise or sample spacing may change which method has the smallest error.
