// =========================================================================
// Lab 6 - Additional Exercise 4.9: DTFT Verification (a)-(h) & Plots (a),(f),(g)
// =========================================================================
clear; clc;

out_dir = "figures";
if ~isdir(out_dir) then mkdir(out_dir); end

N_w = 2001;
w = linspace(-%pi, %pi, N_w);

// 4.9(a)
na = 0:5; Xa_num = ones(na) * exp(-%i * na' * w);
// 4.9(f)
nf = -4:4; Xf_num = (2 - 0.5*nf) * exp(-%i * nf' * w);
// 4.9(g)
ng = -2:2; Xg_num = [-2, -1, 0, 1, 2] * exp(-%i * ng' * w);

function ph = clean_phase(X)
    ph = atan(imag(X), real(X));
    ph(abs(X) < 1e-10) = %nan;
    jumps = find(abs(diff(ph)) > 2.0);
    ph(jumps) = %nan;
endfunction

// --- Plot 4.9(a) ---
fa = scf(491); fa.visible = "off"; fa.axes_size = [960, 660]; fa.background = -2;
subplot(2, 1, 1);
plot(w, abs(Xa_num), "b-", "thickness", 2); xgrid(color("gray70"));
ax = gca(); ax.margins = [0.11, 0.05, 0.14, 0.17];
ax.tight_limits = "on"; ax.data_bounds = [-%pi, 0; %pi, 6.4];
ax.x_ticks = tlist(["ticks", "locations", "labels"], [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
title("$\text{4.9(a): Magnitude Spectrum } |X(\omega)| \text{ for } x(n) = u(n) - u(n-6)$", "fontsize", 3);
xlabel("$\omega \text{ (rad/sample)}$", "fontsize", 2.5); ylabel("$|X(\omega)|$", "fontsize", 2.5);

subplot(2, 1, 2);
plot(w, clean_phase(Xa_num), "r-", "thickness", 2); xgrid(color("gray70"));
ax = gca(); ax.margins = [0.11, 0.05, 0.14, 0.18];
ax.tight_limits = "on"; ax.data_bounds = [-%pi, -%pi-0.2; %pi, %pi+0.2];
ax.x_ticks = tlist(["ticks", "locations", "labels"], [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
ax.y_ticks = tlist(["ticks", "locations", "labels"], [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
title("$\text{4.9(a): Phase Spectrum } \angle X(\omega) \text{ (Principal Value)}$", "fontsize", 3);
xlabel("$\omega \text{ (rad/sample)}$", "fontsize", 2.5); ylabel("$\angle X(\omega) \text{ (rad)}$", "fontsize", 2.5);
xs2png(fa, out_dir + "/add_4_9a_spectrum.png"); close(fa);

// --- Plot 4.9(f) ---
ff = scf(496); ff.visible = "off"; ff.axes_size = [960, 660]; ff.background = -2;
subplot(2, 1, 1);
plot(w, abs(Xf_num), "b-", "thickness", 2); xgrid(color("gray70"));
ax = gca(); ax.margins = [0.11, 0.05, 0.14, 0.17];
ax.tight_limits = "on"; ax.data_bounds = [-%pi, 0; %pi, 19];
ax.x_ticks = tlist(["ticks", "locations", "labels"], [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
title("$\text{4.9(f): Magnitude Spectrum } |X(\omega)| \text{ for } x(n) = 2 - \frac{1}{2}n,\ |n| \le 4$", "fontsize", 3);
xlabel("$\omega \text{ (rad/sample)}$", "fontsize", 2.5); ylabel("$|X(\omega)|$", "fontsize", 2.5);

subplot(2, 1, 2);
plot(w, clean_phase(Xf_num), "r-", "thickness", 2); xgrid(color("gray70"));
ax = gca(); ax.margins = [0.11, 0.05, 0.14, 0.18];
ax.tight_limits = "on"; ax.data_bounds = [-%pi, -%pi-0.2; %pi, %pi+0.2];
ax.x_ticks = tlist(["ticks", "locations", "labels"], [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
ax.y_ticks = tlist(["ticks", "locations", "labels"], [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
title("$\text{4.9(f): Phase Spectrum } \angle X(\omega)$", "fontsize", 3);
xlabel("$\omega \text{ (rad/sample)}$", "fontsize", 2.5); ylabel("$\angle X(\omega) \text{ (rad)}$", "fontsize", 2.5);
xs2png(ff, out_dir + "/add_4_9f_spectrum.png"); close(ff);

// --- Plot 4.9(g) ---
fg = scf(497); fg.visible = "off"; fg.axes_size = [960, 660]; fg.background = -2;
subplot(2, 1, 1);
plot(w, abs(Xg_num), "b-", "thickness", 2); xgrid(color("gray70"));
ax = gca(); ax.margins = [0.11, 0.05, 0.14, 0.17];
ax.tight_limits = "on"; ax.data_bounds = [-%pi, 0; %pi, 6.2];
ax.x_ticks = tlist(["ticks", "locations", "labels"], [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
title("$\text{4.9(g): Magnitude Spectrum } |X(\omega)| = |2\sin\omega + 4\sin 2\omega|$", "fontsize", 3);
xlabel("$\omega \text{ (rad/sample)}$", "fontsize", 2.5); ylabel("$|X(\omega)|$", "fontsize", 2.5);

subplot(2, 1, 2);
plot(w, clean_phase(Xg_num), "r-", "thickness", 2); xgrid(color("gray70"));
ax = gca(); ax.margins = [0.11, 0.05, 0.14, 0.18];
ax.tight_limits = "on"; ax.data_bounds = [-%pi, -%pi/2-0.3; %pi, %pi/2+0.3];
ax.x_ticks = tlist(["ticks", "locations", "labels"], [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
ax.y_ticks = tlist(["ticks", "locations", "labels"], [-%pi/2, 0, %pi/2], ["$-\pi/2$", "$0$", "$\pi/2$"]);
title("$\text{4.9(g): Phase Spectrum } \angle X(\omega) \text{ (Purely Imaginary Odd Spectrum)}$", "fontsize", 3);
xlabel("$\omega \text{ (rad/sample)}$", "fontsize", 2.5); ylabel("$\angle X(\omega) \text{ (rad)}$", "fontsize", 2.5);
xs2png(fg, out_dir + "/add_4_9g_spectrum.png"); close(fg);

mprintf("[4.9] Polished plots saved.\n");
