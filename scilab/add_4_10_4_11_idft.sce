// =========================================================================
// Lab 6 - Additional Exercises 4.10 & 4.11: Inverse DTFT Verification & Plots
// =========================================================================
clear; clc;

out_dir = "figures";
if ~isdir(out_dir) then mkdir(out_dir); end

// --- Problem 4.10(d) ---
n10 = -20:20;
x10 = zeros(n10);
for i = 1:length(n10)
    k = n10(i);
    if k == 0 then x10(i) = 7/8;
    else x10(i) = (sin(%pi*k/8) + sin(3*%pi*k/8) - sin(6*%pi*k/8) - sin(7*%pi*k/8)) / (%pi * k);
    end
end

n_big = -200:200;
x_big = zeros(n_big);
for i = 1:length(n_big)
    k = n_big(i);
    if k == 0 then x_big(i) = 7/8;
    else x_big(i) = (sin(%pi*k/8) + sin(3*%pi*k/8) - sin(6*%pi*k/8) - sin(7*%pi*k/8)) / (%pi * k);
    end
end
w = linspace(-%pi, %pi, 1001);
X_rec = real(x_big * exp(-%i * n_big' * w));
X_tgt = zeros(w);
aw = abs(w);
X_tgt(aw <= %pi/8) = 2;
X_tgt(aw > %pi/8 & aw <= 3*%pi/8) = 1;
X_tgt(aw >= 6*%pi/8 & aw < 7*%pi/8) = 1;
X_tgt(aw >= 7*%pi/8) = 2;

f10 = scf(410); f10.visible = "off"; f10.axes_size = [960, 680]; f10.background = -2;
subplot(2, 1, 1);
plot2d3(n10, x10, style=2);
plot(n10, x10, "bo", "markersize", 5, "markerfacecolor", "blue");
xgrid(color("gray70"));
ax = gca(); ax.margins = [0.10, 0.05, 0.14, 0.17];
ax.tight_limits = "on"; ax.data_bounds = [-20.5, -0.3; 20.5, 1.0];
title("$\text{4.10(d): Inverse DTFT Signal } x(n) \text{ of Fig. P4.10}$", "fontsize", 3);
xlabel("$n$", "fontsize", 2.5); ylabel("$x(n)$", "fontsize", 2.5);

subplot(2, 1, 2);
plot(w, X_tgt, "k--", "thickness", 1.5);
plot(w, X_rec, "b-", "thickness", 2);
legend(["$\text{Target } X(\omega) \text{ (Fig. P4.10)}$", "$\text{Reconstructed DTFT } (|n| \le 200)$"], 1);
xgrid(color("gray70"));
ax = gca(); ax.margins = [0.10, 0.05, 0.14, 0.22];
ax.tight_limits = "on"; ax.data_bounds = [-%pi, -0.2; %pi, 2.35];
ax.x_ticks = tlist(["ticks", "locations", "labels"], ...
    [-%pi, -7*%pi/8, -6*%pi/8, -3*%pi/8, -%pi/8, 0, %pi/8, 3*%pi/8, 6*%pi/8, 7*%pi/8, %pi], ...
    ["$-\pi$", "$-\frac{7\pi}{8}$", "$-\frac{6\pi}{8}$", "$-\frac{3\pi}{8}$", "$-\frac{\pi}{8}$", "$0$", "$\frac{\pi}{8}$", "$\frac{3\pi}{8}$", "$\frac{6\pi}{8}$", "$\frac{7\pi}{8}$", "$\pi$"]);
title("$\text{4.10(d): Frequency-Domain Verification (Target vs Reconstructed } X(\omega)\text{)}$", "fontsize", 3);
xlabel("$\omega \text{ (rad/sample)}$", "fontsize", 2.5); ylabel("$X(\omega)$", "fontsize", 2.5);
xs2png(f10, out_dir + "/add_4_10d_verify.png"); close(f10);

// --- Problem 4.11 ---
nx = -3:1; x = [1, 0, -1, 2, 3];
Xw = x * exp(-%i * nx' * w);
Yw_target = imag(Xw) + real(Xw) .* exp(%i * 2 * w);

ny = -5:3;
y_ana = [0.5, 0, 1 - 0.5*%i, 2, 1 + 2*%i, 0, 0.5 - 2*%i, 0, 0.5*%i];
mprintf("[4.11] Max DTFT error: %.3e\n", max(abs(Yw_target - y_ana * exp(-%i * ny' * w))));

f11 = scf(411); f11.visible = "off"; f11.axes_size = [960, 760]; f11.background = -2;

subplot(3, 1, 1);
plot2d3(ny, real(y_ana), style=2);
plot(ny, real(y_ana), "bo", "markersize", 6, "markerfacecolor", "blue");
xgrid(color("gray70"));
ax = gca(); ax.margins = [0.11, 0.05, 0.16, 0.20];
ax.tight_limits = "on"; ax.data_bounds = [-5.5, -0.3; 3.5, 2.4];
title("$\text{4.11: Real Part } \mathrm{Re}\{y(n)\} = x_e(n+2)$", "fontsize", 2.5);
xlabel("$n$", "fontsize", 2); ylabel("$\mathrm{Re}\{y(n)\}$", "fontsize", 2);

subplot(3, 1, 2);
plot2d3(ny, imag(y_ana), style=5);
plot(ny, imag(y_ana), "ro", "markersize", 6, "markerfacecolor", "red");
xgrid(color("gray70"));
ax = gca(); ax.margins = [0.11, 0.05, 0.16, 0.20];
ax.tight_limits = "on"; ax.data_bounds = [-5.5, -2.5; 3.5, 2.5];
title("$\text{4.11: Imaginary Part } \mathrm{Im}\{y(n)\} = -x_o(n)$", "fontsize", 2.5);
xlabel("$n$", "fontsize", 2); ylabel("$\mathrm{Im}\{y(n)\}$", "fontsize", 2);

subplot(3, 1, 3);
plot2d3(ny, abs(y_ana), style=3);
plot(ny, abs(y_ana), "go", "markersize", 6, "markerfacecolor", "green");
xgrid(color("gray70"));
ax = gca(); ax.margins = [0.11, 0.05, 0.16, 0.22];
ax.tight_limits = "on"; ax.data_bounds = [-5.5, -0.2; 3.5, 2.6];
title("$\text{4.11: Magnitude } |y(n)|$", "fontsize", 2.5);
xlabel("$n$", "fontsize", 2); ylabel("$|y(n)|$", "fontsize", 2);

xs2png(f11, out_dir + "/add_4_11_signal_y.png"); close(f11);
mprintf("[4.10 & 4.11] Plots saved successfully.\n");
