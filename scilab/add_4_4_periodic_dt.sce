// =========================================================================
// Lab 6 - Additional Exercise 4.4: Periodic DT Signal & Parseval Relation
// =========================================================================
clear; clc;

out_dir = "figures";
if ~isdir(out_dir) then mkdir(out_dir); end

N = 6;
x_period = [3, 2, 1, 0, 1, 2];
k = 0:(N-1);
ck = fft(x_period) / N;

P_time = sum(abs(x_period).^2) / N;
P_freq = sum(abs(ck).^2);
mprintf("[4.4] P_time = %.10f, P_freq = %.10f, diff = %.3e\n", P_time, P_freq, abs(P_time - P_freq));

n_disp = -6:11;
x_disp = x_period(modulo(modulo(n_disp, N) + N, N) + 1);
ck_clean = ck; ck_clean(abs(ck_clean) < 1e-12) = 0;
ph_ck = atan(imag(ck_clean), real(ck_clean));

f = scf(44);
f.visible = "off";
f.axes_size = [960, 760];
f.background = -2;

subplot(3, 1, 1);
plot2d3(n_disp, x_disp, style=2);
plot(n_disp, x_disp, "bo", "markersize", 5, "markerfacecolor", "blue");
xgrid(color("gray70"));
ax = gca(); ax.margins = [0.11, 0.05, 0.16, 0.20];
ax.tight_limits = "on"; ax.data_bounds = [-6.5, -0.2; 11.5, 3.5];
title("$\text{4.4(a): Periodic Signal } x(n) \text{ (Fundamental Period } N = 6\text{)}$", "fontsize", 2.5);
xlabel("$n$", "fontsize", 2); ylabel("$x(n)$", "fontsize", 2);

subplot(3, 1, 2);
plot2d3(k, abs(ck), style=5);
plot(k, abs(ck), "ro", "markersize", 6, "markerfacecolor", "red");
xgrid(color("gray70"));
ax = gca(); ax.margins = [0.11, 0.05, 0.16, 0.20];
ax.tight_limits = "on"; ax.data_bounds = [-0.5, -0.1; 5.5, 1.75];
title("$\text{4.4(a): Magnitude Spectrum } |c_k| \ (k = 0, \dots, 5)$", "fontsize", 2.5);
xlabel("$\text{Harmonic index } k$", "fontsize", 2); ylabel("$|c_k|$", "fontsize", 2);

subplot(3, 1, 3);
plot2d3(k, ph_ck, style=3);
plot(k, ph_ck, "go", "markersize", 6, "markerfacecolor", "green");
xgrid(color("gray70"));
ax = gca(); ax.margins = [0.11, 0.05, 0.16, 0.22];
ax.tight_limits = "on"; ax.data_bounds = [-0.5, -1; 5.5, 1];
title("$\text{4.4(a): Phase Spectrum } \angle c_k \ (c_k \ge 0 \Rightarrow \angle c_k = 0)$", "fontsize", 2.5);
xlabel("$\text{Harmonic index } k$", "fontsize", 2); ylabel("$\angle c_k \text{ (rad)}$", "fontsize", 2);

xs2png(f, out_dir + "/add_4_4_periodic_dt.png");
close(f);
mprintf("[4.4] Plot saved successfully.\n");
