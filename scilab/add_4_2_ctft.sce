// =========================================================================
// Lab 6 - Additional Exercise 4.2: CTFT Magnitude and Phase Spectra
// =========================================================================
clear; clc;

out_dir = "figures";
if ~isdir(out_dir) then mkdir(out_dir); end

A = 1; a_val = 1;
F = linspace(-3, 3, 2001);
W = 2 * %pi * F;

Xa_a = A ./ (a_val + %i * W);
Xa_b = (2 * a_val * A) ./ (a_val^2 + W.^2);

f = scf(42);
f.visible = "off";
f.axes_size = [1000, 680];
f.background = -2;

subplot(2, 2, 1);
plot(F, abs(Xa_a), "b-", "thickness", 2);
xgrid(color("gray70"));
ax = gca(); ax.margins = [0.14, 0.05, 0.14, 0.18];
ax.tight_limits = "on"; ax.data_bounds = [-3, 0; 3, 1.15];
title("$\text{4.2(a): } |X_a(F)| \text{ for } Ae^{-at}u(t) \ (A=1, a=1)$", "fontsize", 2.5);
xlabel("$\text{Frequency } F \text{ (Hz)}$", "fontsize", 2); ylabel("$|X_a(F)|$", "fontsize", 2);

subplot(2, 2, 3);
plot(F, atan(imag(Xa_a), real(Xa_a)), "r-", "thickness", 2);
xgrid(color("gray70"));
ax = gca(); ax.margins = [0.15, 0.05, 0.14, 0.18];
ax.tight_limits = "on"; ax.data_bounds = [-3, -%pi/2-0.2; 3, %pi/2+0.2];
ax.y_ticks = tlist(["ticks", "locations", "labels"], ...
    [-%pi/2, -%pi/4, 0, %pi/4, %pi/2], ["$-\pi/2$", "$-\pi/4$", "$0$", "$\pi/4$", "$\pi/2$"]);
title("$\text{4.2(a): } \angle X_a(F) = -\arctan(2\pi F/a)$", "fontsize", 2.5);
xlabel("$\text{Frequency } F \text{ (Hz)}$", "fontsize", 2); ylabel("$\angle X_a(F) \text{ (rad)}$", "fontsize", 2);

subplot(2, 2, 2);
plot(F, abs(Xa_b), "b-", "thickness", 2);
xgrid(color("gray70"));
ax = gca(); ax.margins = [0.14, 0.05, 0.14, 0.18];
ax.tight_limits = "on"; ax.data_bounds = [-3, 0; 3, 2.2];
title("$\text{4.2(b): } |X_a(F)| \text{ for } Ae^{-a|t|} \ (A=1, a=1)$", "fontsize", 2.5);
xlabel("$\text{Frequency } F \text{ (Hz)}$", "fontsize", 2); ylabel("$|X_a(F)|$", "fontsize", 2);

subplot(2, 2, 4);
plot(F, zeros(F), "r-", "thickness", 2);
xgrid(color("gray70"));
ax = gca(); ax.margins = [0.15, 0.05, 0.14, 0.18];
ax.tight_limits = "on"; ax.data_bounds = [-3, -1; 3, 1];
title("$\text{4.2(b): } \angle X_a(F) = 0 \text{ (Real \& Positive)}$", "fontsize", 2.5);
xlabel("$\text{Frequency } F \text{ (Hz)}$", "fontsize", 2); ylabel("$\angle X_a(F) \text{ (rad)}$", "fontsize", 2);

xs2png(f, out_dir + "/add_4_2_ctft.png");
close(f);
mprintf("[4.2] Plot saved successfully.\n");
