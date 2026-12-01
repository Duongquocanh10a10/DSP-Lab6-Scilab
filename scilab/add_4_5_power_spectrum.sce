// =========================================================================
// Lab 6 - Additional Exercise 4.5: Power Density Spectrum & Signal Power
// =========================================================================
clear; clc;

out_dir = "figures";
if ~isdir(out_dir) then mkdir(out_dir); end

N = 8;
n = 0:(N-1);
x = 2 + 2*cos(%pi*n/4) + cos(%pi*n/2) + 0.5*cos(3*%pi*n/4);
ck = fft(x) / N;
psd = abs(ck).^2;

k_sym = -3:4;
psd_sym = abs([ck(6:8), ck(1:5)]).^2;

mprintf("[4.5] Power (time) = %.6f, Power (freq) = %.6f\n", sum(abs(x).^2)/N, sum(psd));

f = scf(45);
f.visible = "off";
f.axes_size = [960, 660];
f.background = -2;

subplot(2, 1, 1);
plot2d3(n, psd, style=2);
plot(n, psd, "bo", "markersize", 6, "markerfacecolor", "blue");
xgrid(color("gray70"));
ax = gca(); ax.margins = [0.11, 0.05, 0.14, 0.17];
ax.tight_limits = "on"; ax.data_bounds = [-0.5, -0.2; 7.5, 4.5];
title("$\text{4.5(a): Power Density Spectrum } |c_k|^2 \text{ over } k \in [0, 7] \ (N = 8)$", "fontsize", 3);
xlabel("$\text{Harmonic index } k$", "fontsize", 2.5); ylabel("$|c_k|^2$", "fontsize", 2.5);

subplot(2, 1, 2);
w_sym = 2 * %pi * k_sym / N;
plot2d3(w_sym, psd_sym, style=5);
plot(w_sym, psd_sym, "ro", "markersize", 6, "markerfacecolor", "red");
xgrid(color("gray70"));
ax = gca(); ax.margins = [0.11, 0.05, 0.14, 0.18];
ax.tight_limits = "on"; ax.data_bounds = [-%pi, -0.2; %pi+0.2, 4.5];
ax.x_ticks = tlist(["ticks", "locations", "labels"], ...
    [-3*%pi/4, -%pi/2, -%pi/4, 0, %pi/4, %pi/2, 3*%pi/4, %pi], ...
    ["$-3\pi/4$", "$-\pi/2$", "$-\pi/4$", "$0$", "$\pi/4$", "$\pi/2$", "$3\pi/4$", "$\pi$"]);
title("$\text{4.5(a): Power Density Spectrum vs } \omega_k = \frac{2\pi k}{8} \ (\text{Total Power } P_x = 53/8 = 6.625)$", "fontsize", 3);
xlabel("$\text{Frequency } \omega_k \text{ (rad/sample)}$", "fontsize", 2.5); ylabel("$|c_k|^2$", "fontsize", 2.5);

xs2png(f, out_dir + "/add_4_5_power_spectrum.png");
close(f);
mprintf("[4.5] Plot saved successfully.\n");
