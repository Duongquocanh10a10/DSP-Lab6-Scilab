// =========================================================================
// Lab 6 - Exercise 5: LTI System Output via Fourier Transform
//   h(n) = delta(n) + delta(n-1),  x(n) = (0.5)^n * u(n)
//   Y(w) = (1 + exp(-j*w)) / (1 - 0.5*exp(-j*w))
//   y(n) = (0.5)^n u(n) + (0.5)^(n-1) u(n-1) = delta(n) + 3*(0.5)^n u(n-1)
// =========================================================================
clear; clc;

out_dir = "figures";
if ~isdir(out_dir) then mkdir(out_dir); end

N_w = 2001;
w = linspace(-%pi, %pi, N_w);

X = 1 ./ (1 - 0.5 * exp(-%i * w));
H = 1 + exp(-%i * w);
Y = H .* X;

n = 0:60;
y_ana = zeros(n);
y_ana(1) = 1;
y_ana(2:$) = 3 * (0.5).^n(2:$);

y_conv = convol([1, 1], (0.5).^n);
y_conv = y_conv(1:length(n));
mprintf("[Ex5] Max time-domain error: %.3e\n", max(abs(y_ana - y_conv)));
mprintf("[Ex5] Max freq-domain error: %.3e\n", max(abs(Y - y_ana * exp(-%i * n' * w))));

phX = atan(imag(X), real(X));
phH = atan(imag(H), real(H)); phH(abs(H) < 1e-10) = %nan;
phY = atan(imag(Y), real(Y)); phY(abs(Y) < 1e-10) = %nan;

// Figure 1: Output Y(w) amplitude & phase
f1 = scf(51);
f1.visible = "off";
f1.axes_size = [960, 660];
f1.background = -2;

subplot(2, 1, 1);
plot(w, abs(Y), "b-", "thickness", 2);
xgrid(color("gray70"));
a = gca();
a.margins = [0.11, 0.05, 0.14, 0.17];
a.tight_limits = "on";
a.data_bounds = [-%pi, 0; %pi, 4.3];
a.x_ticks = tlist(["ticks", "locations", "labels"], ...
    [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
title("$\text{Exercise 5: Output Amplitude Spectrum } |Y(\omega)|$", "fontsize", 3);
xlabel("$\text{Frequency } \omega \text{ (rad/sample)}$", "fontsize", 2.5);
ylabel("$|Y(\omega)|$", "fontsize", 2.5);

subplot(2, 1, 2);
plot(w, phY, "r-", "thickness", 2);
xgrid(color("gray70"));
a = gca();
a.margins = [0.11, 0.05, 0.14, 0.18];
a.tight_limits = "on";
a.data_bounds = [-%pi, -%pi/2-0.25; %pi, %pi/2+0.25];
a.x_ticks = tlist(["ticks", "locations", "labels"], ...
    [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
a.y_ticks = tlist(["ticks", "locations", "labels"], ...
    [-%pi/2, -%pi/4, 0, %pi/4, %pi/2], ["$-\pi/2$", "$-\pi/4$", "$0$", "$\pi/4$", "$\pi/2$"]);
title("$\text{Exercise 5: Output Phase Spectrum } \angle Y(\omega)$", "fontsize", 3);
xlabel("$\text{Frequency } \omega \text{ (rad/sample)}$", "fontsize", 2.5);
ylabel("$\angle Y(\omega) \text{ (rad)}$", "fontsize", 2.5);

xs2png(f1, out_dir + "/ex5_output_spectrum.png");
close(f1);

// Figure 2: Comparison X(w), H(w), Y(w) and y(n)
f2 = scf(52);
f2.visible = "off";
f2.axes_size = [1000, 680];
f2.background = -2;

subplot(2, 2, 1);
plot(w, abs(X), "b-", "thickness", 2);
plot(w, abs(H), "g--", "thickness", 2);
plot(w, abs(Y), "r-", "thickness", 2);
legend(["$|X(\omega)|$", "$|H(\omega)|$", "$|Y(\omega)|$"], 1);
xgrid(color("gray70"));
a = gca(); a.margins = [0.13, 0.05, 0.14, 0.18];
a.tight_limits = "on"; a.data_bounds = [-%pi, 0; %pi, 4.3];
a.x_ticks = tlist(["ticks", "locations", "labels"], ...
    [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
title("$\text{Magnitude: } |X(\omega)|, |H(\omega)|, |Y(\omega)|$", "fontsize", 2.5);
xlabel("$\omega \text{ (rad/sample)}$", "fontsize", 2); ylabel("$\text{Magnitude}$", "fontsize", 2);

subplot(2, 2, 2);
plot(w, phX, "b-", "thickness", 2);
plot(w, phH, "g--", "thickness", 2);
plot(w, phY, "r-", "thickness", 2);
legend(["$\angle X(\omega)$", "$\angle H(\omega)$", "$\angle Y(\omega)$"], 1);
xgrid(color("gray70"));
a = gca(); a.margins = [0.14, 0.05, 0.14, 0.18];
a.tight_limits = "on"; a.data_bounds = [-%pi, -%pi/2-0.25; %pi, %pi/2+0.25];
a.x_ticks = tlist(["ticks", "locations", "labels"], ...
    [-%pi, -%pi/2, 0, %pi/2, %pi], ["$-\pi$", "$-\pi/2$", "$0$", "$\pi/2$", "$\pi$"]);
a.y_ticks = tlist(["ticks", "locations", "labels"], ...
    [-%pi/2, 0, %pi/2], ["$-\pi/2$", "$0$", "$\pi/2$"]);
title("$\text{Phase: } \angle X(\omega), \angle H(\omega), \angle Y(\omega)$", "fontsize", 2.5);
xlabel("$\omega \text{ (rad/sample)}$", "fontsize", 2); ylabel("$\text{Phase (rad)}$", "fontsize", 2);

subplot(2, 1, 2);
n_show = -2:12;
y_show = zeros(n_show);
for i = 1:length(n_show)
    if n_show(i) == 0 then y_show(i) = 1;
    elseif n_show(i) >= 1 then y_show(i) = 3 * (0.5)^n_show(i);
    end
end
plot2d3(n_show, y_show, style=2);
plot(n_show, y_show, "bo", "markersize", 6, "markerfacecolor", "blue");
xgrid(color("gray70"));
a = gca(); a.margins = [0.08, 0.04, 0.14, 0.18];
a.tight_limits = "on"; a.data_bounds = [-2.5, -0.1; 12.5, 1.75];
title("$\text{Time-Domain Output } y(n) = 0.5^n u(n) + 0.5^{n-1} u(n-1)$", "fontsize", 2.5);
xlabel("$n$", "fontsize", 2.5); ylabel("$y(n)$", "fontsize", 2.5);

xs2png(f2, out_dir + "/ex5_full_comparison.png");
close(f2);
mprintf("[Ex5] Plots saved successfully.\n");
