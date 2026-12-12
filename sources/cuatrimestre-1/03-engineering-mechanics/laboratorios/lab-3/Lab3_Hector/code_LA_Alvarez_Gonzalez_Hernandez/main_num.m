%% Lab 3-4 - Compound double pendulum, Session 2 (numerical)
% Mechanics Applied to Aerospace Engineering (UC3M)
% Group LA: Alvarez Iglesias, Gonzalez Rodriguez, Hernandez Bejarano
% Needs exp_data.mat (made by main_exp.m).
% Runtime: about 5 min (grid search of c and Task 5 with RelTol 1e-12).
clear; clc; close all;

% plot style (Script 6 of the guidelines)
set(groot, 'defaultLegendFontSize', 12);
set(groot, 'defaultTextFontSize', 12);
set(groot, 'defaultAxesFontSize', 12);
set(groot, 'defaultAxesLineWidth', 1);
set(groot, 'defaultAxesXMinorTick', 'on');
set(groot, 'defaultAxesYMinorTick', 'on');
set(groot, 'defaultLegendBox', 'off');
set(groot, 'defaultLineLineWidth', 1);
set(groot, 'defaultLineMarkerSize', 5);
set(groot, 'defaultAxesTickLabelInterpreter', 'latex');
set(groot, 'defaultTextInterpreter', 'latex');
set(groot, 'defaultLegendInterpreter', 'latex');

%% Data of the bars (Table 1, both bars of 300 mm)
load('exp_data.mat');
g  = 9.81;     % gravity (m/s^2)
L1 = 0.247;    % pivot distance of bar 1 (m)
L2 = 0.247;    % pivot distance of bar 2 (m)
m1 = 0.480;    % mass of bar 1 (kg)
m2 = 0.480;    % mass of bar 2 (kg)
R1 = L1/2;     % pivot 1 to G1 (m)
R2 = L2/2;     % pivot 2 to G2 (m)
% I1 and I2 about G come from main_exp.m (rounded tips)
fprintf('I1 = %.3e kg m^2, I2 = %.3e kg m^2\n', I1, I2);

options = odeset('RelTol', 1e-8, 'AbsTol', 1e-10);
optPert = odeset('RelTol', 1e-12, 'AbsTol', 1e-14);   % converged runs (Task 1 and Task 5)

%% Task 1: integration with the measured initial conditions
% state X = [theta1; theta2; omega1; omega2], the bars start from rest
X0 = [theta1_0; theta2_0; 0; 0];
fprintf('Initial conditions: theta1 = %.4f rad, theta2 = %.4f rad, omega1 = omega2 = 0\n', theta1_0, theta2_0);
Xd0 = diffeq(0, X0, g, m1, m2, L1, R1, R2, I1, I2);
fprintf('From rest: theta1dd(0) = %.1f rad/s^2, theta2dd(0) = %.1f rad/s^2\n', Xd0(3), Xd0(4));
% 20 points per video frame, so the fast parts are drawn smoothly;
% every 20th point is at the time of a video frame
nSub = 20;
t = linspace(0, t_exp(end), nSub*(numel(t_exp) - 1) + 1)';
% run with RelTol 1e-8, kept to show until when it is converged
[~, X8] = ode23s(@(t,X) diffeq(t, X, g, m1, m2, L1, R1, R2, I1, I2), t, X0, options);
[t, X] = ode23s(@(t,X) diffeq(t, X, g, m1, m2, L1, R1, R2, I1, I2), t, X0, optPert);
E8 = energyOf(X8, g, m1, m2, L1, R1, R2, I1, I2);
i8 = find(abs(X8(:,1) - X(:,1)) > 0.1 | abs(X8(:,2) - X(:,2)) > 0.1, 1);
fprintf('RelTol 1e-8 run: max |E - E(0)| = %.2e J, theta2 from %.2f to %.2f rad; differs from the 1e-12 run by 0.1 rad at t = %.2f s\n', ...
        max(abs(E8 - E8(1))), min(X8(:,2)), max(X8(:,2)), t(i8));
iF = 1:nSub:numel(t);   % model points at the video frames
theta1 = X(:,1);  theta2 = X(:,2);
omega1 = X(:,3);  omega2 = X(:,4);

%% Task 2: pivots and centres of mass, Eqs. (3.1)-(3.5)
xP2 = L1*sin(theta1);         yP2 = -L1*cos(theta1);
xP3 = xP2 + L2*sin(theta2);   yP3 = yP2 - L2*cos(theta2);
x1  = R1*sin(theta1);         y1  = -R1*cos(theta1);
x2  = xP2 + R2*sin(theta2);   y2  = yP2 - R2*cos(theta2);
vx1 = omega1*R1.*cos(theta1);                         vy1 = omega1*R1.*sin(theta1);
vx2 = omega1*L1.*cos(theta1) + omega2*R2.*cos(theta2); vy2 = omega1*L1.*sin(theta1) + omega2*R2.*sin(theta2);
fprintf('Model: theta2 from %.2f to %.2f rad (range of %.1f turns of bar 2)\n', min(theta2), max(theta2), (max(theta2) - min(theta2))/(2*pi));

%% Task 3: energy of each bar
T1 = 0.5*I1*omega1.^2 + 0.5*m1*(vx1.^2 + vy1.^2);
T2 = 0.5*I2*omega2.^2 + 0.5*m2*(vx2.^2 + vy2.^2);
V1 = m1*g*y1;
V2 = m2*g*y2;
E1 = T1 + V1;   % energy of bar 1
E2 = T2 + V2;   % energy of bar 2
E  = E1 + E2;   % total energy
fprintf('E(0) = %.4f J, max |E - E(0)| = %.2e J\n', E(1), max(abs(E - E(1))));
fprintf('Bar 1: E1 from %.3f to %.3f J; bar 2: E2 from %.3f to %.3f J\n', min(E1), max(E1), min(E2), max(E2));

%% Task 4: comparison with the experiment
% first time the model and the video differ by more than 1 rad
dth1 = abs(theta1(iF) - theta1_exp);
dth2 = abs(theta2(iF) - theta2_exp);
iSep = find(dth1 > 1 | dth2 > 1, 1);
tSep = t_exp(iSep);
fprintf('Model and experiment separate (|dtheta| > 1 rad) at t = %.2f s\n', tSep);
iSep05 = find(dth1 > 0.5 | dth2 > 0.5, 1);   % check of the threshold
fprintf('With a threshold of 0.5 rad they separate at t = %.2f s\n', t_exp(iSep05));
i1 = find(t_exp <= 1, 1, 'last');
fprintf('First second: max |dtheta1| = %.3f rad, max |dtheta2| = %.3f rad\n', max(dth1(1:i1)), max(dth2(1:i1)));
dP3 = sqrt((xP3(iF) - xP3_exp).^2 + (yP3(iF) - yP3_exp).^2);
fprintf('Up to separation: max |dP3| = %.3f m\n', max(dP3(1:iSep)));
fprintf('Experiment: range of %.2f turns of bar 2 in the video\n', (max(theta2_exp) - min(theta2_exp))/(2*pi));

% the measured angular velocities at the first frame, tried as initial conditions
om1_exp = gradient(theta1_exp, t_exp);
om2_exp = gradient(theta2_exp, t_exp);
[~, Xw] = ode23s(@(t,X) diffeq(t, X, g, m1, m2, L1, R1, R2, I1, I2), t_exp, [theta1_0; theta2_0; om1_exp(1); om2_exp(1)], options);
fprintf('Measured omega at frame 1: %.2f and %.2f rad/s (frame 3: %.2f and %.2f rad/s)\n', om1_exp(1), om2_exp(1), om1_exp(3), om2_exp(3));
fprintf('Starting with them, first second: max |dtheta1| = %.3f rad, max |dtheta2| = %.3f rad\n', ...
        max(abs(Xw(1:i1,1) - theta1_exp(1:i1))), max(abs(Xw(1:i1,2) - theta2_exp(1:i1))));

%% Extra: friction at the pivots and air drag (real bars against the model)
% viscous torque c times the relative angular velocity at each pivot, same c
% for both; c from a grid so the 1 s mean energy follows the experiment
E_rest = -m1*g*R1 - m2*g*(L1 + R2);          % both bars hanging at rest
nAvg = round(1/(t_exp(2) - t_exp(1)));        % frames in one second
E_avg_num = secondMeans(E(iF), nAvg, numel(E_avg_exp));
cGrid = (0:1:30)*1e-4;                        % N m s
err = zeros(size(cGrid));
for k = 1:numel(cGrid)
    [~, Xc] = ode23s(@(t,X) diffeqDamped(t, X, cGrid(k), g, m1, m2, L1, R1, R2, I1, I2), t_exp, X0, options);
    Ec = energyOf(Xc, g, m1, m2, L1, R1, R2, I1, I2);
    err(k) = sqrt(mean((secondMeans(Ec, nAvg, numel(E_avg_exp)) - E_avg_exp).^2));
end
fprintf('c (1e-4 N m s): rms error (J) %s\n', sprintf('%g: %.2f  ', [cGrid*1e4; err]));
[~, kBest] = min(err);
c = cGrid(kBest);
[~, Xd] = ode23s(@(t,X) diffeqDamped(t, X, c, g, m1, m2, L1, R1, R2, I1, I2), t_exp, X0, options);
Ed = energyOf(Xd, g, m1, m2, L1, R1, R2, I1, I2);
E_avg_d = secondMeans(Ed, nAvg, numel(E_avg_exp));
fprintf('Pivot friction: c = %.1e N m s (rms error of the 1 s means %.3f J; %.3f J with c = 0)\n', c, err(kBest), err(1));
fprintf('Energy above rest in the last second: experiment %.3f J, model %.3f J, damped model %.3f J\n', ...
        E_avg_exp(end) - E_rest, E_avg_num(end) - E_rest, E_avg_d(end) - E_rest);
iSepD = find(abs(Xd(:,1) - theta1_exp) > 1 | abs(Xd(:,2) - theta2_exp) > 1, 1);
fprintf('Damped model and experiment separate at t = %.2f s\n', t_exp(iSepD));

% air drag, order of magnitude: bar side of 12.5 mm facing the air, Cd = 1 (assumed)
rho = 1.2;  Cd = 1;  h = 0.0125;
tip = (0.300 - L1)/2;                         % bar end beyond each pivot (l = 300 mm)
s = linspace(-tip, L1 + tip, 100)';           % whole bar, measured from its upper pivot
Pd = zeros(size(t_exp));
for k = 1:numel(t_exp)
    vn1 = Xd(k,3)*s;                                              % normal speed along bar 1
    vn2 = Xd(k,3)*L1*cos(Xd(k,1) - Xd(k,2)) + Xd(k,4)*s;          % normal speed along bar 2
    Pd(k) = 0.5*rho*Cd*h*trapz(s, abs(vn1).^3 + abs(vn2).^3);
end
fprintf('Air drag: about %.2f J in %.2f s; the pivot torques of the damped model take %.2f J in the same time\n', ...
        trapz(t_exp, Pd), t_exp(end), Ed(1) - Ed(end));

%% Task 5 (extra): theta1(0) = theta2(0) = theta0 and theta0 + eps
% tolerances far below eps (optPert), so the difference is not integration error
eps0 = 1e-10;
tE = 0:0.005:20;   % same times for both runs, so they can be subtracted
th0 = [45 135]*pi/180;
for k = 1:2
    [~, Xa] = ode23s(@(t,X) diffeq(t, X, g, m1, m2, L1, R1, R2, I1, I2), tE, [th0(k); th0(k); 0; 0], optPert);
    [~, Xb] = ode23s(@(t,X) diffeq(t, X, g, m1, m2, L1, R1, R2, I1, I2), tE, [th0(k) + eps0; th0(k) + eps0; 0; 0], optPert);
    d1{k} = abs(Xb(:,1) - Xa(:,1));
    d2{k} = abs(Xb(:,2) - Xa(:,2));
    iBig = find(d1{k} > 1 | d2{k} > 1, 1);
    if isempty(iBig)
        fprintf('theta0 = %3.0f deg: max |dtheta1| = %.1e rad, max |dtheta2| = %.1e rad in 20 s\n', th0(k)*180/pi, max(d1{k}), max(d2{k}));
    else
        fprintf('theta0 = %3.0f deg: |dtheta| reaches 1 rad at t = %.2f s\n', th0(k)*180/pi, tE(iBig));
    end
    i5 = find(tE >= 5, 1);
    fprintf('theta0 = %3.0f deg: |dtheta2| at 5 s = %.1e rad\n', th0(k)*180/pi, d2{k}(i5));
end

%% Figure 4: angles and phase portraits
% phase portraits with theta taken to [-pi, pi], NaN where it jumps
th1w = atan2(sin(theta1), cos(theta1));
th2w = atan2(sin(theta2), cos(theta2));
th1w(abs([0; diff(th1w)]) > pi) = NaN;
th2w(abs([0; diff(th2w)]) > pi) = NaN;

figure('Units', 'centimeters', 'Position', [2 2 17 12])
subplot(2,3,[1 2])
% theta2 spans about 90 rad and theta1 about 5 rad, so two vertical axes
yyaxis left
plot(t, theta1, 'b'); ylabel('$\theta_1$ (rad)'); set(gca, 'YColor', 'b'); ylim([-3 3])
yyaxis right
plot(t, theta2, 'r'); ylabel('$\theta_2$ (rad)'); set(gca, 'YColor', 'r')
grid on; xlim([0 t(end)])
xlabel('$t$ (s)'); title('(a) Model angles')
ax = gca; ax.Position(3) = ax.Position(3) - 0.05;   % room for the label of (d)

subplot(2,3,4)
plot(th1w, omega1, 'b'); grid on
xlim([-pi pi])
xlabel('$\theta_1$ (rad)'); ylabel('$\dot\theta_1$ (rad/s)'); title('(b) Bar 1')

subplot(2,3,5)
plot(th2w, omega2, 'r'); grid on
xlim([-pi pi])
xlabel('$\theta_2$ (rad)'); ylabel('$\dot\theta_2$ (rad/s)'); title('(c) Bar 2')

ax = subplot(2,3,3); ax.Position(1) = ax.Position(1) + 0.05;   % room for the right axis of (a)
plot(th1w, th2w, 'k'); grid on
axis([-pi pi -pi pi])
xlabel('$\theta_1$ (rad)'); ylabel('$\theta_2$ (rad)'); title('(d) $\theta_2$ vs $\theta_1$')

ax = subplot(2,3,6); ax.Position(1) = ax.Position(1) + 0.05;
plot(t, omega2, 'r'); hold on
plot(t, omega1, 'b'); grid on; xlim([0 t(end)])
xlabel('$t$ (s)'); ylabel('$\dot\theta_i$ (rad/s)'); title('(e) $\dot\theta_1$ (blue), $\dot\theta_2$ (red)')
exportgraphics(gcf, 'Fig_4.png', 'Resolution', 600)

%% Figure 5: energy of each bar and change of the total energy
figure('Units', 'centimeters', 'Position', [2 2 17 18])
subplot(3,1,1)
plot(t, T1, 'b'); hold on
plot(t, V1, 'r')
plot(t, E1, 'k'); grid on; axis padded
xlim([0 t(end)])
xlabel('$t$ (s)'); ylabel('Energy (J)'); title('(a) Bar 1')
legend('$T_i$', '$V_i$', '$E_i = T_i + V_i$', 'Location', 'northoutside', 'Orientation', 'horizontal')

subplot(3,1,2)
plot(t, T2, 'b'); hold on
plot(t, V2, 'r')
plot(t, E2, 'k'); grid on; axis padded
xlim([0 t(end)])
xlabel('$t$ (s)'); ylabel('Energy (J)'); title('(b) Bar 2')

% E - E(0) in its own panel, at the scale of J it looks flat
subplot(3,1,3)
plot(t, E - E(1), 'k'); grid on
xlim([0 t(end)]); ylim([-1.2 1.2]*max(abs(E - E(1))))
xlabel('$t$ (s)'); ylabel('$E - E(0)$ (J)'); title('(c) Change of the total energy $E = E_1 + E_2$')
exportgraphics(gcf, 'Fig_5.png', 'Resolution', 600)

%% Figure 6: model against experiment
grey = [0.45 0.45 0.45];   % video points (pivots)
lightGrey = [0.75 0.75 0.75];  % video points (centres of mass)
tZoom = 3;                 % the curves separate after a few seconds
iZ = find(t <= tZoom);
iZe = find(t_exp <= tZoom);
figure('Units', 'centimeters', 'Position', [2 2 17 17])
subplot(3,2,1)
plot(t_exp, theta1_exp, '.', 'Color', grey, 'MarkerSize', 4); hold on
plot(t, theta1, 'b'); grid on
xline(tSep, 'k--', 'LineWidth', 1.5); axis padded
xlim([0 t(end)])
xlabel('$t$ (s)'); ylabel('$\theta_1$ (rad)'); title('(a) Bar 1')

subplot(3,2,2)
plot(t_exp, theta2_exp, '.', 'Color', grey, 'MarkerSize', 4); hold on
plot(t, theta2, 'r'); grid on
xline(tSep, 'k--', 'LineWidth', 1.5); axis padded
xlim([0 t(end)])
xlabel('$t$ (s)'); ylabel('$\theta_2$ (rad)'); title('(b) Bar 2')

subplot(3,2,3)
plot(t_exp(iZe), theta1_exp(iZe), '.', 'Color', grey); hold on
plot(t(iZ), theta1(iZ), 'b'); grid on
xline(tSep, 'k--', 'LineWidth', 1.5); axis padded
xlim([0 tZoom])
xlabel('$t$ (s)'); ylabel('$\theta_1$ (rad)'); title('(c) Bar 1, first 3 s')

subplot(3,2,4)
plot(t_exp(iZe), theta2_exp(iZe), '.', 'Color', grey); hold on
plot(t(iZ), theta2(iZ), 'r'); grid on
xline(tSep, 'k--', 'LineWidth', 1.5); axis padded
xlim([0 tZoom])
xlabel('$t$ (s)'); ylabel('$\theta_2$ (rad)'); title('(d) Bar 2, first 3 s')
legend('Video', 'Model', 'Separation', 'Location', 'southwest', 'Box', 'on', 'Color', 'w')

subplot(3,2,5)
plot(xP2_exp(iZe), yP2_exp(iZe), '.', 'Color', grey); hold on
plot(xG1_exp(iZe), yG1_exp(iZe), '.', 'Color', lightGrey)
plot(xP2(iZ), yP2(iZ), 'b')
plot(x1(iZ), y1(iZ), 'Color', [0 0.6 0.6])
plot(0, 0, 'ko', 'MarkerFaceColor', 'k'); grid on
axis equal; xlim([-0.55 0.55]); ylim([-0.55 0.45])
xlabel('$x$ (m)'); ylabel('$y$ (m)'); title('(e) $P_2$ and $G_1$, first 3 s')

subplot(3,2,6)
plot(xP3_exp(iZe), yP3_exp(iZe), '.', 'Color', grey); hold on
plot(xG2_exp(iZe), yG2_exp(iZe), '.', 'Color', lightGrey)
plot(xP3(iZ), yP3(iZ), 'r')
plot(x2(iZ), y2(iZ), 'm')
plot(0, 0, 'ko', 'MarkerFaceColor', 'k'); grid on
axis equal; xlim([-0.55 0.55]); ylim([-0.55 0.45])
xlabel('$x$ (m)'); ylabel('$y$ (m)'); title('(f) $P_3$ and $G_2$, first 3 s')
exportgraphics(gcf, 'Fig_6.png', 'Resolution', 600)

%% Figure 7: energy above rest, experiment and both models (1 s means)
figure('Units', 'centimeters', 'Position', [2 2 17 7])
plot(t_avg_exp, E_avg_exp - E_rest, 'ko', 'MarkerFaceColor', 'k'); hold on
plot(t_avg_exp, E_avg_num - E_rest, 'b-s')
plot(t_avg_exp, E_avg_d - E_rest, 'r-^'); grid on
xlim([0 t(end)]); ylim([0 3.5])
xlabel('$t$ (s)'); ylabel('$\bar E - E_{\rm rest}$ (J)')
legend('Experiment', 'Model, $c = 0$', sprintf('Model, $c = %.1f \\times 10^{-4}$ N m s', c*1e4), 'Location', 'eastoutside')
exportgraphics(gcf, 'Fig_7.png', 'Resolution', 600)

%% Figure 8: perturbation of the initial conditions
% differences go from 1e-10 to 1, so log axis
figure('Units', 'centimeters', 'Position', [2 2 17 7])
semilogy(tE, d1{1}, 'b'); hold on
semilogy(tE, d2{1}, 'r')
semilogy(tE, d1{2}, 'b--')
semilogy(tE, d2{2}, 'r--'); grid on
xlim([0 20]); ylim([1e-12 1e2])
xlabel('$t$ (s)'); ylabel('$|\Delta\theta|$ (rad)')
legend('$\theta_1$, $45^\circ$', '$\theta_2$, $45^\circ$', '$\theta_1$, $135^\circ$', '$\theta_2$, $135^\circ$', 'Location', 'eastoutside')
exportgraphics(gcf, 'Fig_8.png', 'Resolution', 600)

%% Functions
function Em = secondMeans(E, nAvg, nSec)
    % mean of E over each second, as in main_exp.m
    Em = zeros(1, nSec);
    for i = 1:nSec
        Em(i) = mean(E((i-1)*nAvg+1 : i*nAvg));
    end
end

function E = energyOf(X, g, m1, m2, L1, R1, R2, I1, I2)
    % total energy of the two bars for each row of the state, as in Task 3
    th1 = X(:,1);  th2 = X(:,2);  om1 = X(:,3);  om2 = X(:,4);
    vx2 = om1*L1.*cos(th1) + om2*R2.*cos(th2);
    vy2 = om1*L1.*sin(th1) + om2*R2.*sin(th2);
    E = 0.5*I1*om1.^2 + 0.5*m1*R1^2*om1.^2 - m1*g*R1*cos(th1) ...
      + 0.5*I2*om2.^2 + 0.5*m2*(vx2.^2 + vy2.^2) - m2*g*(L1*cos(th1) + R2*cos(th2));
end

function Xdot = diffeqDamped(t, X, c, g, m1, m2, L1, R1, R2, I1, I2)
    % same model plus the pivot torques: M*dw = Q added to Eqs. (3.14)-(3.15)
    Xdot = diffeq(t, X, g, m1, m2, L1, R1, R2, I1, I2);
    Q = [-c*X(3) + c*(X(4) - X(3)); -c*(X(4) - X(3))];
    M12 = m2*L1*R2*cos(X(1) - X(2));
    M = [I1 + m1*R1^2 + m2*L1^2, M12; M12, I2 + m2*R2^2];
    Xdot(3:4) = Xdot(3:4) + M\Q;
end

function Xdot = diffeq(t, X, g, m1, m2, L1, R1, R2, I1, I2)
    th1 = X(1);  th2 = X(2);
    om1 = X(3);  om2 = X(4);
    % denominator, Eq. (3.16)
    D = 2*I2*L1^2*m2 + 2*I2*m1*R1^2 + L1^2*m2^2*R2^2 + 2*m1*m2*R1^2*R2^2 ...
        + 2*I1*(I2 + m2*R2^2) - L1^2*m2^2*R2^2*cos(2*(th1 - th2));
    % Eq. (3.14)
    dom1 = -(2*g*m1*R1*(I2 + m2*R2^2)*sin(th1) ...
           + L1*m2*(g*(2*I2 + m2*R2^2)*sin(th1) ...
           + R2*(g*m2*R2*sin(th1 - 2*th2) ...
           + 2*(om2^2*(I2 + m2*R2^2) + om1^2*L1*m2*R2*cos(th1 - th2))*sin(th1 - th2))))/D;
    % Eq. (3.15)
    dom2 = m2*R2*(-g*(2*I1 + L1^2*m2 + 2*m1*R1^2)*sin(th2) ...
           + L1*(g*m1*R1*sin(th2) + 2*om1^2*(I1 + L1^2*m2 + m1*R1^2)*sin(th1 - th2) ...
           + om2^2*L1*m2*R2*sin(2*(th1 - th2)) + g*m1*R1*sin(2*th1 - th2) ...
           + g*L1*m2*sin(2*th1 - th2)))/D;
    Xdot = [om1; om2; dom1; dom2];
end
