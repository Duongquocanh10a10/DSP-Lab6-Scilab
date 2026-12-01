// =========================================================================
// Lab 6 - Additional Exercise 4.1: Full-Wave Rectified Sinusoid
// =========================================================================
clear; clc;

out_dir = "figures";
if ~isdir(out_dir) then mkdir(out_dir); end

A = 1; tau = 1;
t = linspace(-1.5*tau, 2.5*tau, 1000);
xa = A * abs(sin(%pi * t / tau));

k = -10:10;
ck = 2 * A ./ (%pi * (1 - 4 * k.^2));
psd = abs(ck).^2;

k_big = -1000:1000;
P_freq = sum(abs(2*A ./ (%pi*(1 - 4*k_big.^2))).^2);
mprintf("[4.1] P_time = %.10f, P_freq = %.10f, diff = %.3e\n", A^2/2, P_freq, abs(A^2/2 - P_freq));

f = scf(41);
f.visible = "off";
f.axes_size = [960, 660];
f.background = -2;

subplot(2, 1, 1);
plot(t, xa, "b-", "thickness", 2);
xgrid(color("gray70"));
a = gca(); a.margins = [0.11, 0.05, 0.14, 0.17];
a.tight_limits = "on"; a.data_bounds = [-1.5, -0.05; 2.5, 1.2];
title("$\text{Problem 4.1: Full-Wave Rectified Sinusoid } x_a(t) = A|\sin(\pi t/\tau)| \ (A=1, \tau=1)$", "fontsize", 3);
xlabel("$t/\tau$", "fontsize", 2.5);
ylabel("$x_a(t)$", "fontsize", 2.5);

subplot(2, 1, 2);
plot2d3(k, psd, style=5);
plot(k, psd, "ro", "markersize", 5, "markerfacecolor", "red");
xgrid(color("gray70"));
a = gca(); a.margins = [0.11, 0.05, 0.14, 0.18];
a.tight_limits = "on"; a.data_bounds = [-10.5, -0.02; 10.5, 0.48];
title("$\text{Problem 4.1(c): Power Spectral Density } |c_k|^2 = \frac{4A^2}{\pi^2(1-4k^2)^2} \text{ at } F_k = k/\tau$", "fontsize", 3);
xlabel("$\text{Harmonic index } k = F\tau$", "fontsize", 2.5);
ylabel("$|c_k|^2$", "fontsize", 2.5);

xs2png(f, out_dir + "/add_4_1_rectified.png");
close(f);
mprintf("[4.1] Plot saved successfully.\n");
