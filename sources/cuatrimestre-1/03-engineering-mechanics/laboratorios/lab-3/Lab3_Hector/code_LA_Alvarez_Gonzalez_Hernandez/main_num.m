%% Lab 3-4 - Compound double pendulum, Session 2 (numerical)
% Mechanics Applied to Aerospace Engineering (UC3M)
% Group LA: Álvarez Iglesias, González Rodríguez, Hernández Bejarano
% Needs exp_data.mat (made by main_exp.m).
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

%% Task 1: integration with the measured initial conditions
% state X = [theta1; theta2; omega1; omega2], released from rest
X0 = [theta1_0; theta2_0; 0; 0];
fprintf('Initial conditions: theta1 = %.4f rad, theta2 = %.4f rad, omega1 = omega2 = 0\n', theta1_0, theta2_0);
[t, X] = ode23s(@(t,X) diffeq(t, X, g, m1, m2, L1, R1, R2, I1, I2), t_exp, X0, options);
theta1 = X(:,1);  theta2 = X(:,2);
omega1 = X(:,3);  omega2 = X(:,4);

%% Task 2: pivots and centres of mass, Eqs. (3.1)-(3.5)
xP2 = L1*sin(theta1);         yP2 = -L1*cos(theta1);
xP3 = xP2 + L2*sin(theta2);   yP3 = yP2 - L2*cos(theta2);
x1  = R1*sin(theta1);         y1  = -R1*cos(theta1);
x2  = xP2 + R2*sin(theta2);   y2  = yP2 - R2*cos(theta2);
vx1 = omega1*R1.*cos(theta1);                         vy1 = omega1*R1.*sin(theta1);
vx2 = omega1*L1.*cos(theta1) + omega2*R2.*cos(theta2); vy2 = omega1*L1.*sin(theta1) + omega2*R2.*sin(theta2);
fprintf('Model: theta2 from %.2f to %.2f rad (net span of %.1f turns of bar 2)\n', min(theta2), max(theta2), (max(theta2) - min(theta2))/(2*pi));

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
dth1 = abs(theta1 - theta1_exp);
dth2 = abs(theta2 - theta2_exp);
iSep = find(dth1 > 1 | dth2 > 1, 1);
tSep = t(iSep);
fprintf('Model and experiment separate (|dtheta| > 1 rad) at t = %.2f s\n', tSep);
i1 = find(t <= 1, 1, 'last');
fprintf('First second: max |dtheta1| = %.3f rad, max |dtheta2| = %.3f rad\n', max(dth1(1:i1)), max(dth2(1:i1)));
fprintf('Up to separation: max |dP3| = %.3f m\n', max(sqrt((xP3(1:iSep) - xP3_exp(1:iSep)).^2 + (yP3(1:iSep) - yP3_exp(1:iSep)).^2)));
fprintf('Experiment: net span of %.2f turns of bar 2 in the video\n', (max(theta2_exp) - min(theta2_exp))/(2*pi));

%% Extra: friction at the pivots and air drag (real bars against the model)
% viscous torque c times the relative angular velocity at each pivot, same c
% for both; c from a grid so the 1 s mean energy follows the experiment
E_rest = -m1*g*R1 - m2*g*(L1 + R2);          % both bars hanging at rest
nAvg = round(1/(t(2) - t(1)));  nSec = numel(E_avg_exp);
binMean = @(E) mean(reshape(E(1:nAvg*nSec), nAvg, nSec), 1);
E_avg_num = binMean(E);
assert(max(abs(energyOf(X, g, m1, m2, L1, R1, R2, I1, I2) - E)) < 1e-9);   % same energy as Task 3
cGrid = (0:1:30)*1e-4;                        % N m s
err = zeros(size(cGrid));
for k = 1:numel(cGrid)
    [~, Xc] = ode23s(@(t,X) diffeqDamped(t, X, cGrid(k), g, m1, m2, L1, R1, R2, I1, I2), t_exp, X0, options);
    err(k) = sqrt(mean((binMean(energyOf(Xc, g, m1, m2, L1, R1, R2, I1, I2)) - E_avg_exp).^2));
end
[~, kBest] = min(err);
c = cGrid(kBest);
[~, Xd] = ode23s(@(t,X) diffeqDamped(t, X, c, g, m1, m2, L1, R1, R2, I1, I2), t_exp, X0, options);
Ed = energyOf(Xd, g, m1, m2, L1, R1, R2, I1, I2);
assert(all(diff(Ed) < 1e-6), 'damped energy must not grow');   % dE/dt = -c(w1^2 + (w2-w1)^2)
E_avg_d = binMean(Ed);
fprintf('Pivot friction: c = %.1e N m s (rms error of the 1 s means %.3f J; %.3f J with c = 0)\n', c, err(kBest), err(1));
fprintf('Energy above rest in the last second: experiment %.3f J, model %.3f J, damped model %.3f J\n', ...
        E_avg_exp(end) - E_rest, E_avg_num(end) - E_rest, E_avg_d(end) - E_rest);
iSepD = find(abs(Xd(:,1) - theta1_exp) > 1 | abs(Xd(:,2) - theta2_exp) > 1, 1);
fprintf('Damped model and experiment separate at t = %.2f s\n', t(iSepD));

% air drag, order of magnitude: bar edge 12.5 mm facing the air, Cd = 1 (assumed)
rho = 1.2;  Cd = 1;  h = 0.0125;
tip = (0.300 - L1)/2;                         % bar end beyond each pivot (l = 300 mm)
s = linspace(-tip, L1 + tip, 100)';           % whole bar, measured from its upper pivot
Pd = zeros(size(t));
for k = 1:numel(t)
    vn1 = Xd(k,3)*s;                                              % normal speed along bar 1
    vn2 = Xd(k,3)*L1*cos(Xd(k,1) - Xd(k,2)) + Xd(k,4)*s;          % normal speed along bar 2
    Pd(k) = 0.5*rho*Cd*h*trapz(s, abs(vn1).^3 + abs(vn2).^3);
end
fprintf('Air drag: about %.2f J lost in %.1f s (the experiment loses %.2f J between the first and the last second)\n', ...
        trapz(t, Pd), t(end), E_avg_exp(1) - E_avg_exp(end));

%% Task 5 (extra): theta1(0) = theta2(0) = theta0 and theta0 + eps
eps0 = 1e-10;
tE = 0:0.005:20;   % same times for both runs, so they can be subtracted
th0 = [45 135]*pi/180;
for k = 1:2
    [~, Xa] = ode23s(@(t,X) diffeq(t, X, g, m1, m2, L1, R1, R2, I1, I2), tE, [th0(k); th0(k); 0; 0], options);
    [~, Xb] = ode23s(@(t,X) diffeq(t, X, g, m1, m2, L1, R1, R2, I1, I2), tE, [th0(k) + eps0; th0(k) + eps0; 0; 0], options);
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
% same run written every 2 ms, so the fast parts are not drawn as straight chords
tf = (0:0.002:t(end))';
[tf, Xf] = ode23s(@(t,X) diffeq(t, X, g, m1, m2, L1, R1, R2, I1, I2), tf, X0, options);
assert(max(abs(interp1(tf, Xf(:,2), t) - theta2)) < 1e-2)   % same trajectory as Task 1
% phase portraits with theta taken to [-pi, pi], NaN where it jumps
w1 = atan2(sin(Xf(:,1)), cos(Xf(:,1)));
w2 = atan2(sin(Xf(:,2)), cos(Xf(:,2)));
w1(abs([0; diff(w1)]) > pi) = NaN;
w2(abs([0; diff(w2)]) > pi) = NaN;

figure('Units', 'centimeters', 'Position', [2 2 17 12])
subplot(2,2,[1 2])
plot(tf, Xf(:,1), 'b'); hold on
plot(tf, Xf(:,2), 'r'); grid on
xlim([0 t(end)])
xlabel('$t$ (s)'); ylabel('$\theta$ (rad)'); title('(a) Model angles')
legend('$\theta_1$', '$\theta_2$', 'Location', 'southwest')

subplot(2,2,3)
plot(w1, Xf(:,3), 'b'); grid on
xlim([-pi pi])
xlabel('$\theta_1$ (rad)'); ylabel('$\dot\theta_1$ (rad/s)'); title('(b) Bar 1')

subplot(2,2,4)
plot(w2, Xf(:,4), 'r'); grid on
xlim([-pi pi])
xlabel('$\theta_2$ (rad)'); ylabel('$\dot\theta_2$ (rad/s)'); title('(c) Bar 2')
exportgraphics(gcf, 'Fig_4.png', 'Resolution', 600)

%% Figure 5: energy of each bar and total
% E - E(0) in its own panel, at the scale of J it looks flat
figure('Units', 'centimeters', 'Position', [2 2 17 10])
subplot(2,1,1)
plot(t, E1, 'b'); hold on
plot(t, E2, 'r')
plot(t, E, 'k'); grid on
xlim([0 t(end)])
xlabel('$t$ (s)'); ylabel('$E$ (J)'); title('(a) Energy of each bar')
legend('$E_1$', '$E_2$', '$E = E_1 + E_2$', 'Location', 'eastoutside')

subplot(2,1,2)
plot(t, E - E(1), 'k'); grid on
xlim([0 t(end)])
xlabel('$t$ (s)'); ylabel('$E - E(0)$ (J)'); title('(b) Change of the total energy')
exportgraphics(gcf, 'Fig_5.png', 'Resolution', 600)

%% Figure 6: model against experiment
% dots are the video, lines the model (said in the caption)
tZoom = 3;   % the curves separate after a few seconds
iZ = find(t <= tZoom);
figure('Units', 'centimeters', 'Position', [2 2 17 14])
subplot(3,2,1)
plot(t, theta1_exp, 'b.'); hold on
plot(t, theta1, 'b'); grid on
xline(tSep, 'k--')
xlim([0 t(end)])
xlabel('$t$ (s)'); ylabel('$\theta_1$ (rad)'); title('(a) Bar 1')

subplot(3,2,2)
plot(t, theta2_exp, 'r.'); hold on
plot(t, theta2, 'r'); grid on
xline(tSep, 'k--')
xlim([0 t(end)])
xlabel('$t$ (s)'); ylabel('$\theta_2$ (rad)'); title('(b) Bar 2')

subplot(3,2,3)
plot(t(iZ), theta1_exp(iZ), 'b.'); hold on
plot(t(iZ), theta1(iZ), 'b'); grid on
xline(tSep, 'k--')
xlabel('$t$ (s)'); ylabel('$\theta_1$ (rad)'); title('(c) Bar 1, first 3 s')

subplot(3,2,4)
plot(t(iZ), theta2_exp(iZ), 'r.'); hold on
plot(t(iZ), theta2(iZ), 'r'); grid on
xline(tSep, 'k--')
xlabel('$t$ (s)'); ylabel('$\theta_2$ (rad)'); title('(d) Bar 2, first 3 s')

subplot(3,2,5)
plot(xP2_exp(iZ), yP2_exp(iZ), 'b.'); hold on
plot(xP2(iZ), yP2(iZ), 'b')
plot(xG1_exp(iZ), yG1_exp(iZ), 'c.')
plot(x1(iZ), y1(iZ), 'c'); grid on
axis equal; xlim([-0.55 0.55]); ylim([-0.55 0.45])
xlabel('$x$ (m)'); ylabel('$y$ (m)'); title('(e) $P_2$ and $G_1$, first 3 s')

subplot(3,2,6)
plot(xP3_exp(iZ), yP3_exp(iZ), 'r.'); hold on
plot(xP3(iZ), yP3(iZ), 'r')
plot(xG2_exp(iZ), yG2_exp(iZ), 'm.')
plot(x2(iZ), y2(iZ), 'm'); grid on
axis equal; xlim([-0.55 0.55]); ylim([-0.55 0.45])
xlabel('$x$ (m)'); ylabel('$y$ (m)'); title('(f) $P_3$ and $G_2$, first 3 s')
exportgraphics(gcf, 'Fig_6.png', 'Resolution', 600)

%% Figure 7: perturbation of the initial conditions
% differences go from 1e-10 to 1, so log axis
figure('Units', 'centimeters', 'Position', [2 2 17 7])
semilogy(tE, d1{1}, 'b'); hold on
semilogy(tE, d2{1}, 'r')
semilogy(tE, d1{2}, 'b--')
semilogy(tE, d2{2}, 'r--'); grid on
xlim([0 20]); ylim([1e-12 1e1])
xlabel('$t$ (s)'); ylabel('$|\Delta\theta|$ (rad)')
legend('$\theta_1$, $45^\circ$', '$\theta_2$, $45^\circ$', '$\theta_1$, $135^\circ$', '$\theta_2$, $135^\circ$', 'Location', 'eastoutside')
exportgraphics(gcf, 'Fig_7.png', 'Resolution', 600)

%% Figure 8: energy above rest, experiment and both models (1 s means)
figure('Units', 'centimeters', 'Position', [2 2 17 7])
plot(t_avg_exp, E_avg_exp - E_rest, 'ko', 'MarkerFaceColor', 'k'); hold on
plot(t_avg_exp, E_avg_num - E_rest, 'b-s')
plot(t_avg_exp, E_avg_d - E_rest, 'r-^'); grid on
xlim([0 t(end)]); ylim([0 3.5])
xlabel('$t$ (s)'); ylabel('$\bar E - E_{\rm rest}$ (J)')
legend('Experiment', 'Model, $c = 0$', sprintf('Model, $c = %.1f \\times 10^{-4}$ N m s', c*1e4), 'Location', 'eastoutside')
exportgraphics(gcf, 'Fig_8.png', 'Resolution', 600)

%% Functions
function E = energyOf(X, g, m1, m2, L1, R1, R2, I1, I2)
    % total energy of the two bars for each row of the state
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
