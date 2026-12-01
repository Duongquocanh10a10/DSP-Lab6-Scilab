// =========================================================================
// Lab 6 - Exercise 4: Frequency Response of LTI System
//   y(n) + 0.1*y(n-1) + 0.2*y(n-2) = x(n)
//   H(w) = 1 / (1 + 0.1*exp(-j*w) + 0.2*exp(-j*2*w))
// =========================================================================
clear; clc;

out_dir = "figures";
if ~isdir(out_dir) then mkdir(out_dir); end

p = roots([1, 0.1, 0.2]);
mprintf("[Ex4] Pole magnitudes: %.6f, %.6f (both < 1 => BIBO stable)\n", abs(p(1)), abs(p(2)));

N_w = 2001;
w = linspace(-%pi, %pi, N_w);
H = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-%i * 2 * w));

N_imp = 100;
h = zeros(1, N_imp);
h(1) = 1; h(2) = -0.1;
for k = 3:N_imp
    h(k) = -0.1 * h(k-1) - 0.2 * h(k-2);
end
H_num = h * exp(-%i * (0:(N_imp-1))' * w);
mprintf("[Ex4] Max error (Analytical H(w) vs DTFT of h(n)): %.3e\n", max(abs(H - H_num)));

magH = abs(H);
phH  = atan(imag(H), real(H));

f = scf(40);
f.visible = "off";
f.axes_size = [960, 660];
f.background = -2;

subplot(2, 1, 1);
plot(w, magH, "b-", "thickness", 2);
xgrid(color("gray70"));
a = gca();
a.margins = [0.11, 0.05, 0.14, 0.17];
a.tight_limits = "on";
a.data_bounds = [-%pi, 0.7; %pi, 1.35];
a.x_ticks = tlist(["ticks", "locations", "labels"], ...
    [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
title("$\text{Exercise 4: Amplitude Spectrum } |H(\omega)| \text{ of } y(n)+0.1y(n-1)+0.2y(n-2)=x(n)$", "fontsize", 3);
xlabel("$\text{Frequency } \omega \text{ (rad/sample)}$", "fontsize", 2.5);
ylabel("$|H(\omega)|$", "fontsize", 2.5);

subplot(2, 1, 2);
plot(w, phH, "r-", "thickness", 2);
xgrid(color("gray70"));
a = gca();
a.margins = [0.11, 0.05, 0.14, 0.18];
a.tight_limits = "on";
a.data_bounds = [-%pi, -0.4; %pi, 0.4];
a.x_ticks = tlist(["ticks", "locations", "labels"], ...
    [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
title("$\text{Exercise 4: Phase Spectrum } \angle H(\omega)$", "fontsize", 3);
xlabel("$\text{Frequency } \omega \text{ (rad/sample)}$", "fontsize", 2.5);
ylabel("$\angle H(\omega) \text{ (rad)}$", "fontsize", 2.5);

xs2png(f, out_dir + "/ex4_lti_spectrum.png");
close(f);
mprintf("[Ex4] Plot saved successfully.\n");
