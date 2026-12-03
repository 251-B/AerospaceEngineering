%% Lab Sessions 3 & 4: Compound Double Pendulum (Numerical)
% Mechanics Applied to Aerospace Engineering, UC3M
% Ismael Martin Diez, David Martin Garcia, Alejandro Ranz Remartinez
%
% Runs on its own, with no user input. If exp_data.mat (written once by
% main_exp.m and shipped in this folder) is present, the simulation uses the
% bars, initial state and duration of the experiment and also draws the
% experimental-numerical comparison; otherwise it uses the nominal case below.
clc; clear; close all;

set(groot, 'defaultAxesTickLabelInterpreter', 'latex');
set(groot, 'defaultTextInterpreter', 'latex');
set(groot, 'defaultLegendInterpreter', 'latex');
set(groot, 'defaultAxesFontSize', 10);
set(groot, 'defaultTextFontSize', 10);
set(groot, 'defaultLegendFontSize', 9);
set(groot, 'defaultLineLineWidth', 1.2);
set(groot, 'defaultAxesLineWidth', 0.8);
set(groot, 'defaultAxesXMinorTick', 'on');
set(groot, 'defaultAxesYMinorTick', 'on');
set(groot, 'defaultLegendBox', 'off');

if ~isfolder('figures'), mkdir('figures'); end

%% Bars (Table 1) and nominal case
names = {'Long', 'Medium', 'Short'};
l_tab = [0.350, 0.300, 0.250];   % bar length l [m]
L_tab = [0.297, 0.247, 0.197];   % pivot distance L [m]
m_tab = [0.560, 0.480, 0.400];   % mass [kg]
upper = 1;  lower = 2;           % nominal pair: Long on top, Medium below
ICs   = [pi/2; pi/2; 0; 0];      % nominal release: both bars horizontal, at rest
t_end = 10;                      % [s]

has_exp = isfile('exp_data.mat');
if has_exp
    ex = load('exp_data.mat');
    upper = ex.upper;  lower = ex.lower;
    ICs   = [ex.th1(1); ex.th2(1); ex.th1d(1); ex.th2d(1)];
    t_end = ex.t(end);
end

g  = 9.81;              % gravity [m/s^2]
w  = 0.050;             % bar width [m]
l1 = l_tab(upper);  L1 = L_tab(upper);  m1 = m_tab(upper);  R1 = L1/2;
l2 = l_tab(lower);  L2 = L_tab(lower);  m2 = m_tab(lower);  R2 = L2/2;
I1 = bar_inertia(l1, w, m1);
I2 = bar_inertia(l2, w, m2);
f  = @(t, X) diffeq(t, X, g, m1, m2, L1, R1, R2, I1, I2);

fprintf('=== Bar Moments of Inertia (Table 1) ===\n');
for k = 1:3
    fprintf('%s bar: I = %.4e kg*m^2\n', names{k}, bar_inertia(l_tab(k), w, m_tab(k)));
end
fprintf('\nCase: upper = %s, lower = %s, source = %s\n', names{upper}, names{lower}, ...
    ternary(has_exp, 'experiment (exp_data.mat)', 'nominal'));

%% Main simulation (ode23s, as required by the lab guidelines)
t_span  = linspace(0, t_end, round(400*t_end) + 1)';
options = odeset('RelTol', 1e-8, 'AbsTol', 1e-10);
[t, X]  = ode23s(f, t_span, ICs, options);

th1 = X(:, 1);  th2 = X(:, 2);  th1d = X(:, 3);  th2d = X(:, 4);
K = kinematics(th1, th2, th1d, th2d, L1, R1, L2, R2);
[T0, V0, E0, K] = energies(K, th1d, th2d, m1, m2, I1, I2, g);
E1 = K.T1 + K.V1;  E2 = K.T2 + K.V2;
dE0 = E0 - E0(1);

fprintf('\n=== Main simulation (ICs = [%.4f, %.4f, %.4f, %.4f]) ===\n', ICs);
fprintf('th1 in [%.2f, %.2f] rad, th2 in [%.2f, %.2f] rad (unwrapped)\n', min(th1), max(th1), min(th2), max(th2));
fprintf('max|th1dot| = %.1f rad/s, max|th2dot| = %.1f rad/s\n', max(abs(th1d)), max(abs(th2d)));
idx_flip = find(abs(th2) >= pi, 1, 'first');
if ~isempty(idx_flip)
    fprintf('first full turn of the lower bar (|theta2| >= pi) at t = %.2f s\n', t(idx_flip));
end
fprintf('T1 in [%.2f, %.2f] J, V1 in [%.2f, %.2f] J, E1 in [%.2f, %.2f] J\n', min(K.T1), max(K.T1), min(K.V1), max(K.V1), min(E1), max(E1));
fprintf('T2 in [%.2f, %.2f] J, V2 in [%.2f, %.2f] J, E2 in [%.2f, %.2f] J\n', min(K.T2), max(K.T2), min(K.V2), max(K.V2), min(E2), max(E2));
fprintf('E0(0) = %.4f J, max|E0 - E0(0)| = %.1e J\n', E0(1), max(abs(dE0)));

[th1_w, t_th1w] = wrap_break(th1, t);
[th2_w, t_th2w] = wrap_break(th2, t);
reach = 1.08*(L1 + L2);

%% Fig. 3: angles, angular rates and trajectories
fig3 = figure('Units', 'centimeters', 'Position', [2 2 17 5.6], 'Color', 'w');
try theme(fig3, 'light'); end
tiledlayout(1, 3, 'TileSpacing', 'compact', 'Padding', 'compact');

nexttile
plot(t_th1w, th1_w, 'b-', 'DisplayName', '$i=1$'); hold on;
plot(t_th2w, th2_w, 'r-', 'DisplayName', '$i=2$');
ylim([-pi*1.08 pi*1.08]);
yticks([-pi -pi/2 0 pi/2 pi]);
yticklabels({'$-\pi$','$-\pi/2$','$0$','$\pi/2$','$\pi$'});
xlabel('$t$ [s]');  ylabel('$\theta_i$ [rad]');  title('(a)');
legend('Location', 'northoutside', 'Orientation', 'horizontal');
grid on;

nexttile
plot(t, th1d, 'b-', 'DisplayName', '$i=1$'); hold on;
plot(t, th2d, 'r-', 'DisplayName', '$i=2$');
xlabel('$t$ [s]');  ylabel('$\dot{\theta}_i$ [rad/s]');  title('(b)');
legend('Location', 'northoutside', 'Orientation', 'horizontal');
grid on;

nexttile
plot(K.xP3, K.yP3, '-', 'Color', [0.6 0.6 0.6], 'LineWidth', 0.5, 'DisplayName', '$P_3$'); hold on;
plot(K.xG2, K.yG2, 'm-', 'LineWidth', 0.6, 'DisplayName', '$G_2$');
plot(K.xP2, K.yP2, 'r-', 'LineWidth', 1.1, 'DisplayName', '$P_2$');
plot(K.xG1, K.yG1, 'b-', 'LineWidth', 1.1, 'DisplayName', '$G_1$');
plot(0, 0, 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 4, 'DisplayName', '$P_1$');
axis equal;  xlim([-reach reach]);  ylim([-reach 0.45*reach]);
xlabel('$x$ [m]');  ylabel('$y$ [m]');  title('(c)');
legend('Location', 'northoutside', 'NumColumns', 3);
grid on;

exportgraphics(fig3, 'figures/num_kinematics_traj.png', 'Resolution', 300);

%% Fig. 4: phase portraits (the three kinds of the Session 4 slides)
[th1_p, th1d_p] = wrap_break(th1, th1d);
[th2_p, th2d_p] = wrap_break(th2, th2d);
[th1_q, th2_q]  = wrap_pair(th1, th2);

fig4 = figure('Units', 'centimeters', 'Position', [2 2 17 4.8], 'Color', 'w');
try theme(fig4, 'light'); end
tiledlayout(1, 4, 'TileSpacing', 'compact', 'Padding', 'compact');
pi_ticks = {[-pi 0 pi], {'$-\pi$','$0$','$\pi$'}};

nexttile
plot(th1_p, th1d_p, 'b-', 'LineWidth', 0.7); hold on;
plot(th1_p(1), th1d_p(1), 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 4);
xlim([-pi pi]);  xticks(pi_ticks{1});  xticklabels(pi_ticks{2});
xlabel('$\theta_1$ [rad]');  ylabel('$\dot{\theta}_1$ [rad/s]');  title('(a)');
grid on;

nexttile
plot(th2_p, th2d_p, 'r-', 'LineWidth', 0.5); hold on;
plot(th2_p(1), th2d_p(1), 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 4);
xlim([-pi pi]);  xticks(pi_ticks{1});  xticklabels(pi_ticks{2});
xlabel('$\theta_2$ [rad]');  ylabel('$\dot{\theta}_2$ [rad/s]');  title('(b)');
grid on;

nexttile
plot(th1_q, th2_q, 'k-', 'LineWidth', 0.5); hold on;
plot(th1_q(1), th2_q(1), 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 4);
xlim([-pi pi]);  ylim([-pi pi]);
xticks(pi_ticks{1});  xticklabels(pi_ticks{2});  yticks(pi_ticks{1});  yticklabels(pi_ticks{2});
xlabel('$\theta_1$ [rad]');  ylabel('$\theta_2$ [rad]');  title('(c)');
grid on;

nexttile
plot(th1d, th2d, 'k-', 'LineWidth', 0.5); hold on;
plot(th1d(1), th2d(1), 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 4);
xlabel('$\dot{\theta}_1$ [rad/s]');  ylabel('$\dot{\theta}_2$ [rad/s]');  title('(d)');
grid on;

exportgraphics(fig4, 'figures/phase_portraits.png', 'Resolution', 300);

%% Fig. 5: energies
fig5 = figure('Units', 'centimeters', 'Position', [2 2 17 9.5], 'Color', 'w');
try theme(fig5, 'light'); end
tiledlayout(2, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

nexttile
plot(t, E1, 'k-', 'DisplayName', '$E_0^{B_1}$'); hold on;
plot(t, K.T1, 'b-', 'DisplayName', '$T_0^{B_1}$');
plot(t, K.V1, 'r-', 'DisplayName', '$V_0^{B_1}$');
xlabel('$t$ [s]');  ylabel('Energy [J]');  title('(a) Bar 1');
legend('Location', 'northoutside', 'Orientation', 'horizontal');
grid on;

nexttile
plot(t, E2, 'k-', 'DisplayName', '$E_0^{B_2}$'); hold on;
plot(t, K.T2, 'b-', 'DisplayName', '$T_0^{B_2}$');
plot(t, K.V2, 'r-', 'DisplayName', '$V_0^{B_2}$');
xlabel('$t$ [s]');  ylabel('Energy [J]');  title('(b) Bar 2');
legend('Location', 'northoutside', 'Orientation', 'horizontal');
grid on;

nexttile
plot(t, E1, 'b-', 'DisplayName', '$E_0^{B_1}$'); hold on;
plot(t, E2, 'r-', 'DisplayName', '$E_0^{B_2}$');
plot(t, E0, 'k-', 'LineWidth', 1.4, 'DisplayName', '$E_0$');
xlabel('$t$ [s]');  ylabel('Energy [J]');  title('(c) Whole pendulum');
legend('Location', 'northoutside', 'Orientation', 'horizontal');
grid on;

nexttile
plot(t, dE0, 'k-');
xlabel('$t$ [s]');  ylabel('$E_0 - E_0(0)$ [J]');  title('(d) Numerical drift');
grid on;

exportgraphics(fig5, 'figures/num_energies.png', 'Resolution', 300);

%% Fig. 6: experiment vs simulation (only when exp_data.mat is present)
if has_exp
    d_exp = abs(ex.th2 - interp1(t, th2, ex.t));
    i_agr = find(d_exp > 0.1, 1, 'first');
    t_agr = ex.t(end);  if ~isempty(i_agr), t_agr = ex.t(i_agr); end
    V0_min = -g*(m1*R1 + m2*(L1 + R2));   % potential energy of the hanging rest position
    fprintf('\n=== Experiment vs Simulation ===\n');
    fprintf('|theta2_exp - theta2_num| > 0.1 rad first at t = %.2f s\n', t_agr);
    fprintf('E0_exp: start %.4f J, end %.4f J, loss %.1f %% of E0(0) - V0_min\n', ...
        ex.E0(1), ex.E0(end), 100*(ex.E0(1) - ex.E0(end))/(ex.E0(1) - V0_min));

    fig6 = figure('Units', 'centimeters', 'Position', [2 2 17 9.5], 'Color', 'w');
    try theme(fig6, 'light'); end
    tiledlayout(2, 2, 'TileSpacing', 'compact', 'Padding', 'compact');
    for i = 1:2
        nexttile
        th_e = ex.(sprintf('th%d', i));  th_n = X(:, i);
        plot(ex.t, th_e, 'k-', 'DisplayName', 'Experiment'); hold on;
        plot(t, th_n, 'r--', 'DisplayName', 'Simulation');
        xline(t_agr, 'b:', 'HandleVisibility', 'off');
        xlabel('$t$ [s]');  ylabel(sprintf('$\\theta_%d$ [rad]', i));
        title(sprintf('(%s)', char('a' + i - 1)));
        legend('Location', 'northoutside', 'Orientation', 'horizontal');
        grid on;
    end
    nexttile
    w_e = ex.t <= t_agr;  w_n = t <= t_agr;
    plot(ex.xP3(w_e), ex.yP3(w_e), 'k-', 'LineWidth', 0.6, 'DisplayName', '$P_3$, $G_2$ exp.'); hold on;
    plot(ex.xG2(w_e), ex.yG2(w_e), 'k-', 'LineWidth', 0.6, 'HandleVisibility', 'off');
    plot(K.xP3(w_n), K.yP3(w_n), 'r--', 'LineWidth', 0.6, 'DisplayName', '$P_3$, $G_2$ sim.');
    plot(K.xG2(w_n), K.yG2(w_n), 'r--', 'LineWidth', 0.6, 'HandleVisibility', 'off');
    plot(ex.xP2(w_e), ex.yP2(w_e), 'k-', 'HandleVisibility', 'off');
    plot(ex.xG1(w_e), ex.yG1(w_e), 'k-', 'HandleVisibility', 'off');
    plot(K.xP2(w_n), K.yP2(w_n), 'r--', 'HandleVisibility', 'off');
    plot(K.xG1(w_n), K.yG1(w_n), 'r--', 'HandleVisibility', 'off');
    axis equal;  xlim([-reach reach]);  ylim([-reach 0.45*reach]);
    xlabel('$x$ [m]');  ylabel('$y$ [m]');  title('(c) $t \le t_{\mathrm{agr}}$');
    legend('Location', 'northoutside', 'Orientation', 'horizontal');
    grid on;
    nexttile
    plot(ex.t, ex.E0, 'k-', 'DisplayName', '$E_0$ exp.'); hold on;
    plot(t, E0, 'r--', 'DisplayName', '$E_0$ sim.');
    xlabel('$t$ [s]');  ylabel('$E_0$ [J]');  title('(d)');
    legend('Location', 'northoutside', 'Orientation', 'horizontal');
    grid on;
    exportgraphics(fig6, 'figures/exp_vs_num.png', 'Resolution', 300);
end

%% Extra Credit: perturbation of the initial conditions
% Both angles start at theta0 or at theta0 + eps, from rest (eps from the guide).
eps_pert = 1e-10;       % perturbation [rad]
t_pert = linspace(0, 20, 4001)';
options_pert = odeset('RelTol', 1e-11, 'AbsTol', 1e-13);

th0_a = pi/4;
[~, X45]  = ode23s(f, t_pert, [th0_a; th0_a; 0; 0], options_pert);
[~, X45p] = ode23s(f, t_pert, [th0_a + eps_pert; th0_a + eps_pert; 0; 0], options_pert);

th0_b = 3*pi/4;
[~, X135]  = ode23s(f, t_pert, [th0_b; th0_b; 0; 0], options_pert);
[~, X135p] = ode23s(f, t_pert, [th0_b + eps_pert; th0_b + eps_pert; 0; 0], options_pert);

dth1_45  = abs(X45p(:,1) - X45(:,1));
dth2_45  = abs(X45p(:,2) - X45(:,2));
dth1_135 = abs(X135p(:,1) - X135(:,1));
dth2_135 = abs(X135p(:,2) - X135(:,2));

fprintf('\n=== Perturbation study (eps = %.0e rad, 20 s) ===\n', eps_pert);
fprintf('45 deg: max|theta2| = %.2f rad, max|dtheta1| = %.1e rad, max|dtheta2| = %.1e rad\n', ...
    max(abs(X45(:,2))), max(dth1_45), max(dth2_45));
idx = find(max(dth1_135, dth2_135) >= 0.1, 1, 'first');
if ~isempty(idx)
    fprintf('135 deg: separation above 0.1 rad from t = %.1f s\n', t_pert(idx));
end

%% Fig. 7: perturbation study
fig7 = figure('Units', 'centimeters', 'Position', [2 2 17 5.1], 'Color', 'w');
try theme(fig7, 'light'); end
tiledlayout(1, 3, 'TileSpacing', 'compact', 'Padding', 'compact');

nexttile
plot(t_pert, X45(:,2), 'b-', 'DisplayName', '$\theta_0$'); hold on;
plot(t_pert, X45p(:,2), 'r--', 'DisplayName', '$\theta_0+\varepsilon$');
xlabel('$t$ [s]');  ylabel('$\theta_2$ [rad]');  title('(a) $\theta_0 = 45^\circ$');
legend('Location', 'northoutside', 'Orientation', 'horizontal');
grid on;

nexttile
plot(t_pert, X135(:,2), 'b-', 'DisplayName', '$\theta_0$'); hold on;
plot(t_pert, X135p(:,2), 'r--', 'DisplayName', '$\theta_0+\varepsilon$');
xlabel('$t$ [s]');  ylabel('$\theta_2$ [rad]');  title('(b) $\theta_0 = 135^\circ$');
legend('Location', 'northoutside', 'Orientation', 'horizontal');
grid on;

nexttile
semilogy(t_pert, max(dth1_45, 1e-16), 'b-', 'DisplayName', '$|\Delta\theta_1|$, $45^\circ$'); hold on;
semilogy(t_pert, max(dth2_45, 1e-16), 'b--', 'DisplayName', '$|\Delta\theta_2|$, $45^\circ$');
semilogy(t_pert, max(dth1_135, 1e-16), 'r-', 'DisplayName', '$|\Delta\theta_1|$, $135^\circ$');
semilogy(t_pert, max(dth2_135, 1e-16), 'r--', 'DisplayName', '$|\Delta\theta_2|$, $135^\circ$');
ylim([1e-15 2e2]);
yticks([1e-15 1e-10 1e-5 1e0]);
xlabel('$t$ [s]');  ylabel('Separation [rad]');  title('(c)');
legend('Location', 'northoutside', 'NumColumns', 2);
grid on;

exportgraphics(fig7, 'figures/perturbation_study.png', 'Resolution', 300);

%% Local functions
function Xdot = diffeq(~, X, g, m1, m2, L1, R1, R2, I1, I2)
th1  = X(1);
th2  = X(2);
th1d = X(3);
th2d = X(4);

D = 2*I2*L1^2*m2 + 2*I2*m1*R1^2 + L1^2*m2^2*R2^2 + 2*m1*m2*R1^2*R2^2 ...
    + 2*I1*(I2 + m2*R2^2) - L1^2*m2^2*R2^2*cos(2*(th1 - th2));

th1dd = -(2*g*m1*R1*(I2 + m2*R2^2)*sin(th1) ...
    + L1*m2*(g*(2*I2 + m2*R2^2)*sin(th1) ...
    + R2*(g*m2*R2*sin(th1 - 2*th2) ...
    + 2*(th2d^2*(I2 + m2*R2^2) + th1d^2*L1*m2*R2*cos(th1 - th2))*sin(th1 - th2)))) / D;

th2dd = (m2*R2*(-(g*(2*I1 + L1^2*m2 + 2*m1*R1^2)*sin(th2)) ...
    + L1*(g*m1*R1*sin(th2) ...
    + 2*th1d^2*(I1 + L1^2*m2 + m1*R1^2)*sin(th1 - th2) ...
    + th2d^2*L1*m2*R2*sin(2*(th1 - th2)) ...
    + g*m1*R1*sin(2*th1 - th2) + g*L1*m2*sin(2*th1 - th2)))) / D;

Xdot = [th1d; th2d; th1dd; th2dd];
end

function K = kinematics(th1, th2, th1d, th2d, L1, R1, L2, R2)
K.xG1 = R1*sin(th1);           K.yG1 = -R1*cos(th1);
K.xP2 = L1*sin(th1);           K.yP2 = -L1*cos(th1);
K.xG2 = K.xP2 + R2*sin(th2);   K.yG2 = K.yP2 - R2*cos(th2);
K.xP3 = K.xP2 + L2*sin(th2);   K.yP3 = K.yP2 - L2*cos(th2);
K.vG1x = R1*th1d.*cos(th1);    K.vG1y = R1*th1d.*sin(th1);
K.vG2x = L1*th1d.*cos(th1) + R2*th2d.*cos(th2);
K.vG2y = L1*th1d.*sin(th1) + R2*th2d.*sin(th2);
end

function [T0, V0, E0, K] = energies(K, th1d, th2d, m1, m2, I1, I2, g)
T1 = 0.5*I1*th1d.^2 + 0.5*m1*(K.vG1x.^2 + K.vG1y.^2);
T2 = 0.5*I2*th2d.^2 + 0.5*m2*(K.vG2x.^2 + K.vG2y.^2);
V1 = m1*g*K.yG1;  V2 = m2*g*K.yG2;
T0 = T1 + T2;  V0 = V1 + V2;  E0 = T0 + V0;
K.T1 = T1;  K.T2 = T2;  K.V1 = V1;  K.V2 = V2;
end

function I = bar_inertia(l, w, m)
r = w/2;
A_rect = (l - w)*w;
A_circ = pi*r^2;
A_tot  = A_rect + A_circ;
m_rect = m*(A_rect/A_tot);
m_circ = m*(A_circ/A_tot);
I_rect = (1/12)*m_rect*((l - w)^2 + w^2);
I_circ = m_circ*(0.5*r^2 + ((l - w)/2)^2 + (l - w)*(4*r/(3*pi)));
I = I_rect + I_circ;
end

function s = ternary(c, a, b)
if c, s = a; else, s = b; end
end

function [th_out, y_out] = wrap_break(th, y)
% Wraps th to [-pi, pi] and puts NaN at each 2*pi jump so no line crosses the plot
th_w = atan2(sin(th(:)), cos(th(:)));
cut = [false; abs(diff(th_w)) > pi];
th_out = th_w;  y_out = y(:);
th_out(cut) = NaN;  y_out(cut) = NaN;
end

function [a_out, b_out] = wrap_pair(a, b)
% Wraps both angles to [-pi, pi] and breaks the line where either one jumps
a_w = atan2(sin(a(:)), cos(a(:)));
b_w = atan2(sin(b(:)), cos(b(:)));
cut = [false; abs(diff(a_w)) > pi | abs(diff(b_w)) > pi];
a_out = a_w;  b_out = b_w;
a_out(cut) = NaN;  b_out(cut) = NaN;
end
