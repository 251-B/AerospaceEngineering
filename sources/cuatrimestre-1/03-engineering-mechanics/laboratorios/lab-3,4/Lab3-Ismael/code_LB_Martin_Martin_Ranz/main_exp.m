%% Lab Sessions 3 & 4: Compound Double Pendulum (Experimental)
% Mechanics Applied to Aerospace Engineering, UC3M
% Ismael Martin Diez, David Martin Garcia, Alejandro Ranz Remartinez
%
% Runs on its own, with no user input and no toolbox. It reads the raw marker
% tracks of the Session 4 video, tracking_raw_LB.mat, which holds
%   P          nF x 2 x 3 marker centroids in image pixels [column row]
%              (row grows downwards), markers 1 = P1 (blue), 2 = P2 (red),
%              3 = P3 (green), NaN where a marker was missed
%   frameRate  video frame rate [frames/s]
%   H          image height [px]
% It writes figures/exp_kinematics_energy.png and exp_data.mat, which
% main_num.m reads to start the simulation from the measured state.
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

%% Session 4 settings
% Times are counted from the first tracked frame (frame 600 of the video).
upper   = 3;      % assigned upper bar: 1 Long, 2 Medium, 3 Short
lower   = 3;      % assigned lower bar
t_start = 1.300;  % [s] frame 679, the hand is clear of the bars
t_stop  = 19.50;  % [s] frame 1770, before the hand enters to stop the bars
sg_win  = 7;      % [frames] Savitzky-Golay window (odd), 0 = no smoothing

names = {'Long', 'Medium', 'Short'};
l_tab = [0.350, 0.300, 0.250];  L_tab = [0.297, 0.247, 0.197];  m_tab = [0.560, 0.480, 0.400];
g  = 9.81;  w = 0.050;
l1 = l_tab(upper);  L1 = L_tab(upper);  m1 = m_tab(upper);  R1 = L1/2;
l2 = l_tab(lower);  L2 = L_tab(lower);  m2 = m_tab(lower);  R2 = L2/2;
I1 = bar_inertia(l1, w, m1);
I2 = bar_inertia(l2, w, m2);

%% Pixels to metres
raw = load('tracking_raw_LB.mat', 'P', 'frameRate', 'H');
P   = raw.P;  fps = raw.frameRate;  dt = 1/fps;
nF  = size(P, 1);
t   = (0:nF-1)'*dt;
fprintf('=== Tracking data ===\n%d frames at %.2f fps (%.2f s)\n', nF, fps, t(end));
for k = 1:3
    fprintf('marker %d missed in %d frames (%.1f %%)\n', k, sum(isnan(P(:,1,k))), 100*mean(isnan(P(:,1,k))));
end

% The image row grows downwards: y = H - row is the only flip needed
P(:, 2, :) = raw.H - P(:, 2, :);
for k = 1:3
    P(:, :, k) = fillmissing(P(:, :, k), 'pchip', 1, 'EndValues', 'nearest');
end
P = P - median(P(:, :, 1), 1);     % origin at the fixed pivot P1
if sg_win > 2
    for k = 1:3
        P(:, :, k) = smoothdata(P(:, :, k), 1, 'sgolay', sg_win);
    end
end
d12_px = vecnorm(P(:, :, 2) - P(:, :, 1), 2, 2);
s = L1 / median(d12_px);             % [m/px], from the known pivot distance L1
P = s*P;
L1_trk = vecnorm(P(:, :, 2) - P(:, :, 1), 2, 2);
L2_trk = vecnorm(P(:, :, 3) - P(:, :, 2), 2, 2);
fprintf('scale %.4e m/px; tracked L1 = %.4f +- %.4f m (%.3f), L2 = %.4f +- %.4f m (%.3f)\n', ...
    s, mean(L1_trk), std(L1_trk), L1, mean(L2_trk), std(L2_trk), L2);

% Time window after the release
keep = t >= t_start & t <= t_stop;
t = t(keep) - t(find(keep, 1));
xP1 = P(keep, 1, 1);  yP1 = P(keep, 2, 1);
xP2 = P(keep, 1, 2);  yP2 = P(keep, 2, 2);
xP3 = P(keep, 1, 3);  yP3 = P(keep, 2, 3);
fprintf('gravity check: mean y of P2 = %.3f m (must be negative, else y is flipped)\n', mean(yP2));

%% Angles, centres of mass, rates and energies
th1 = unwrap(atan2(xP2 - xP1, -(yP2 - yP1)));
th2 = unwrap(atan2(xP3 - xP2, -(yP3 - yP2)));
xG1 = (xP1 + xP2)/2;  yG1 = (yP1 + yP2)/2;   % R1 = L1/2
xG2 = (xP2 + xP3)/2;  yG2 = (yP2 + yP3)/2;   % R2 = L2/2

th1d = ddt(th1, dt);  th2d = ddt(th2, dt);
T1 = 0.5*I1*th1d.^2 + 0.5*m1*(ddt(xG1, dt).^2 + ddt(yG1, dt).^2);
T2 = 0.5*I2*th2d.^2 + 0.5*m2*(ddt(xG2, dt).^2 + ddt(yG2, dt).^2);
V1 = m1*g*yG1;  V2 = m2*g*yG2;
T0 = T1 + T2;  V0 = V1 + V2;  E0 = T0 + V0;
V0_min = -g*(m1*R1 + m2*(L1 + R2));

fprintf('\n=== Experimental results (%s upper, %s lower) ===\n', names{upper}, names{lower});
fprintf('initial state: theta1 = %.4f rad, theta2 = %.4f rad, theta1dot = %.4f rad/s, theta2dot = %.4f rad/s\n', ...
    th1(1), th2(1), th1d(1), th2d(1));
fprintf('th1 in [%.2f, %.2f] rad, th2 in [%.2f, %.2f] rad (unwrapped)\n', min(th1), max(th1), min(th2), max(th2));
fprintf('max|th1dot| = %.1f rad/s, max|th2dot| = %.1f rad/s\n', max(abs(th1d)), max(abs(th2d)));
fprintf('E0: start %.4f J, end %.4f J, loss %.1f %% of the released energy E0(0) - V0_min = %.4f J\n', ...
    E0(1), E0(end), 100*(E0(1) - E0(end))/(E0(1) - V0_min), E0(1) - V0_min);

save('exp_data.mat', 't', 'th1', 'th2', 'th1d', 'th2d', 'xP2', 'yP2', 'xP3', 'yP3', ...
    'xG1', 'yG1', 'xG2', 'yG2', 'E0', 'upper', 'lower');

%% Fig. 2: experimental kinematics and energies
[th1_w, t1w] = wrap_break(th1, t);
[th2_w, t2w] = wrap_break(th2, t);
reach = 1.08*(L1 + L2);

fig2 = figure('Units', 'centimeters', 'Position', [2 2 17 11], 'Color', 'w');
try theme(fig2, 'light'); end
tiledlayout(2, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

nexttile
plot(t1w, th1_w, 'b-', 'DisplayName', '$i=1$'); hold on;
plot(t2w, th2_w, 'r-', 'DisplayName', '$i=2$');
ylim([-pi*1.08 pi*1.08]);  yticks([-pi 0 pi]);  yticklabels({'$-\pi$','$0$','$\pi$'});
xlabel('$t$ [s]');  ylabel('$\theta_i$ [rad]');  title('(a)');
legend('Location', 'northoutside', 'Orientation', 'horizontal');
grid on;

nexttile
plot(t, th1d, 'b-', 'DisplayName', '$i=1$'); hold on;
plot(t, th2d, 'r-', 'DisplayName', '$i=2$');
xlabel('$t$ [s]');  ylabel('$\dot{\theta}_i$ [rad/s]');  title('(b)');
grid on;

nexttile
plot(xP3, yP3, '-', 'Color', [0.6 0.6 0.6], 'LineWidth', 0.5, 'DisplayName', '$P_3$'); hold on;
plot(xG2, yG2, 'm-', 'LineWidth', 0.6, 'DisplayName', '$G_2$');
plot(xP2, yP2, 'r-', 'DisplayName', '$P_2$');
plot(xG1, yG1, 'b-', 'DisplayName', '$G_1$');
plot(0, 0, 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 4, 'DisplayName', '$P_1$');
axis equal;  xlim([-reach reach]);  ylim([-reach 0.45*reach]);  xticks(-0.4:0.2:0.4);
xlabel('$x$ [m]');  ylabel('$y$ [m]');  title('(c)');
legend('Location', 'eastoutside');
grid on;

nexttile
plot(t, T0, 'b-', 'DisplayName', '$T_0$'); hold on;
plot(t, V0, 'r-', 'DisplayName', '$V_0$');
plot(t, E0, 'k-', 'LineWidth', 1.4, 'DisplayName', '$E_0$');
xlabel('$t$ [s]');  ylabel('Energy [J]');  title('(d)');
legend('Location', 'northoutside', 'Orientation', 'horizontal');
grid on;

exportgraphics(fig2, 'figures/exp_kinematics_energy.png', 'Resolution', 300);

%% Local functions
function d = ddt(f, dt)
% Second-order finite differences: central inside, one-sided at both ends
d = zeros(size(f));
d(2:end-1) = (f(3:end) - f(1:end-2))/(2*dt);
d(1)   = (-3*f(1) + 4*f(2) - f(3))/(2*dt);
d(end) = (3*f(end) - 4*f(end-1) + f(end-2))/(2*dt);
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

function [th_out, y_out] = wrap_break(th, y)
% Wraps th to [-pi, pi] and puts NaN at each 2*pi jump so no line crosses the plot
th_w = atan2(sin(th(:)), cos(th(:)));
cut = [false; abs(diff(th_w)) > pi];
th_out = th_w;  y_out = y(:);
th_out(cut) = NaN;  y_out(cut) = NaN;
end
