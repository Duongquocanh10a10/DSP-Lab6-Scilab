// =========================================================================
// Lab 6 - Exercise 3: Amplitude and Phase Spectrum of Discrete-Time Signals
//   x1(n) = (0.1)^n * u(n)
//   x2(n) = delta(n) + delta(n-1) + delta(n-2) + delta(n-3)
// =========================================================================
clear; clc;

out_dir = "figures";
if ~isdir(out_dir) then mkdir(out_dir); end

N_w = 2001;
w = linspace(-%pi, %pi, N_w);

// --- Signal 1: x1(n) = (0.1)^n u(n) ---
X1_ana = 1 ./ (1 - 0.1 * exp(-%i * w));
n1 = 0:50;
x1 = (0.1).^n1;
X1_num = x1 * exp(-%i * n1' * w);
mprintf("[Ex3 - x1] Max error (Analytical vs Numerical): %.3e\n", max(abs(X1_ana - X1_num)));

mag1 = abs(X1_ana);
ph1  = atan(imag(X1_ana), real(X1_ana));

f1 = scf(31);
f1.visible = "off";
f1.axes_size = [960, 660];
f1.background = -2;

subplot(2, 1, 1);
plot(w, mag1, "b-", "thickness", 2);
xgrid(color("gray70"));
a = gca();
a.margins = [0.11, 0.05, 0.14, 0.17];
a.tight_limits = "on";
a.data_bounds = [-%pi, 0.85; %pi, 1.15];
a.x_ticks = tlist(["ticks", "locations", "labels"], ...
    [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
title("$\text{Exercise 3a: Amplitude Spectrum } |X_1(\omega)| \text{ of } x_1(n) = 0.1^n u(n)$", "fontsize", 3);
xlabel("$\text{Frequency } \omega \text{ (rad/sample)}$", "fontsize", 2.5);
ylabel("$|X_1(\omega)|$", "fontsize", 2.5);

subplot(2, 1, 2);
plot(w, ph1, "r-", "thickness", 2);
xgrid(color("gray70"));
a = gca();
a.margins = [0.11, 0.05, 0.14, 0.18];
a.tight_limits = "on";
a.data_bounds = [-%pi, -0.15; %pi, 0.15];
a.x_ticks = tlist(["ticks", "locations", "labels"], ...
    [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
title("$\text{Exercise 3a: Phase Spectrum } \angle X_1(\omega) \text{ of } x_1(n) = 0.1^n u(n)$", "fontsize", 3);
xlabel("$\text{Frequency } \omega \text{ (rad/sample)}$", "fontsize", 2.5);
ylabel("$\angle X_1(\omega) \text{ (rad)}$", "fontsize", 2.5);

xs2png(f1, out_dir + "/ex3_x1_spectrum.png");
close(f1);

// --- Signal 2: x2(n) = delta(n) + delta(n-1) + delta(n-2) + delta(n-3) ---
n2 = 0:3;
x2 = [1, 1, 1, 1];
X2_num = x2 * exp(-%i * n2' * w);

X2_ana = zeros(w);
for k = 1:length(w)
    if abs(sin(w(k)/2)) < 1e-12 then
        X2_ana(k) = 4;
    else
        X2_ana(k) = exp(-%i * 1.5 * w(k)) * sin(2 * w(k)) / sin(w(k)/2);
    end
end
mprintf("[Ex3 - x2] Max error (Analytical vs Numerical): %.3e\n", max(abs(X2_ana - X2_num)));

mag2 = abs(X2_num);
ph2 = atan(imag(X2_num), real(X2_num));
// Mask exact zeros & phase discontinuities for clean plotting
ph2(abs(X2_num) < 1e-10) = %nan;
jumps = find(abs(diff(ph2)) > 2.0);
ph2(jumps) = %nan;

f2 = scf(32);
f2.visible = "off";
f2.axes_size = [960, 660];
f2.background = -2;

subplot(2, 1, 1);
plot(w, mag2, "b-", "thickness", 2);
xgrid(color("gray70"));
a = gca();
a.margins = [0.11, 0.05, 0.14, 0.17];
a.tight_limits = "on";
a.data_bounds = [-%pi, 0; %pi, 4.3];
a.x_ticks = tlist(["ticks", "locations", "labels"], ...
    [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
title("$\text{Exercise 3b: Amplitude Spectrum } |X_2(\omega)| \text{ of } x_2(n) = \sum_{k=0}^{3}\delta(n-k)$", "fontsize", 3);
xlabel("$\text{Frequency } \omega \text{ (rad/sample)}$", "fontsize", 2.5);
ylabel("$|X_2(\omega)|$", "fontsize", 2.5);

subplot(2, 1, 2);
plot(w, ph2, "r-", "thickness", 2);
xgrid(color("gray70"));
a = gca();
a.margins = [0.11, 0.05, 0.14, 0.18];
a.tight_limits = "on";
a.data_bounds = [-%pi, -%pi-0.2; %pi, %pi+0.2];
a.x_ticks = tlist(["ticks", "locations", "labels"], ...
    [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
a.y_ticks = tlist(["ticks", "locations", "labels"], ...
    [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
title("$\text{Exercise 3b: Phase Spectrum } \angle X_2(\omega) \text{ (Principal Value)}$", "fontsize", 3);
xlabel("$\text{Frequency } \omega \text{ (rad/sample)}$", "fontsize", 2.5);
ylabel("$\angle X_2(\omega) \text{ (rad)}$", "fontsize", 2.5);

xs2png(f2, out_dir + "/ex3_x2_spectrum.png");
close(f2);
mprintf("[Ex3] Plots saved successfully.\n");
