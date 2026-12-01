// =========================================================================
// Lab 6 - Additional Exercise 4.3: Triangular Pulse & Periodic Extension
// =========================================================================
clear; clc;

out_dir = "figures";
if ~isdir(out_dir) then mkdir(out_dir); end

tau = 1; Tp = 3;
F = linspace(-4, 4, 2001);
Xa = zeros(F);
for i = 1:length(F)
    if abs(F(i)) < 1e-12 then Xa(i) = tau;
    else Xa(i) = tau * (sin(%pi * F(i) * tau) / (%pi * F(i) * tau))^2;
    end
end

k = -12:12;
Fk = k / Tp;
ck = zeros(k);
for i = 1:length(k)
    if k(i) == 0 then ck(i) = tau / Tp;
    else ck(i) = (tau / Tp) * (sin(%pi * k(i) * tau / Tp) / (%pi * k(i) * tau / Tp))^2;
    end
end

f = scf(43);
f.visible = "off";
f.axes_size = [960, 760];
f.background = -2;

subplot(3, 1, 1);
plot(F, abs(Xa), "b-", "thickness", 2);
xgrid(color("gray70"));
ax = gca(); ax.margins = [0.11, 0.05, 0.16, 0.20];
ax.tight_limits = "on"; ax.data_bounds = [-4, -0.05; 4, 1.15];
title("$\text{4.3(a): Magnitude Spectrum } |X_a(F)| = \tau\,\mathrm{sinc}^2(F\tau) \ (\tau=1)$", "fontsize", 2.5);
xlabel("$\text{Frequency } F \text{ (Hz)}$", "fontsize", 2); ylabel("$|X_a(F)|$", "fontsize", 2);

subplot(3, 1, 2);
plot(F, zeros(F), "r-", "thickness", 2);
xgrid(color("gray70"));
ax = gca(); ax.margins = [0.11, 0.05, 0.16, 0.20];
ax.tight_limits = "on"; ax.data_bounds = [-4, -1; 4, 1];
title("$\text{4.3(a): Phase Spectrum } \angle X_a(F) = 0 \text{ (Non-negative Real Spectrum)}$", "fontsize", 2.5);
xlabel("$\text{Frequency } F \text{ (Hz)}$", "fontsize", 2); ylabel("$\angle X_a(F) \text{ (rad)}$", "fontsize", 2);

subplot(3, 1, 3);
plot(F, Xa / Tp, "b--", "thickness", 1.5);
plot2d3(Fk, ck, style=5);
plot(Fk, ck, "ro", "markersize", 5, "markerfacecolor", "red");
legend(["$\frac{1}{T_p}X_a(F) \text{ (Envelope)}$", "$c_k \text{ at } F = k/T_p$"], 1);
xgrid(color("gray70"));
ax = gca(); ax.margins = [0.11, 0.05, 0.16, 0.22];
ax.tight_limits = "on"; ax.data_bounds = [-4, -0.02; 4, 0.4];
title("$\text{4.3(c): Verification } c_k = \frac{1}{T_p} X_a(k/T_p) \ (\tau=1, T_p=3)$", "fontsize", 2.5);
xlabel("$\text{Frequency } F \text{ (Hz)}$", "fontsize", 2); ylabel("$\text{Amplitude}$", "fontsize", 2);

xs2png(f, out_dir + "/add_4_3_triangle.png");
close(f);
mprintf("[4.3] Plot saved successfully.\n");
