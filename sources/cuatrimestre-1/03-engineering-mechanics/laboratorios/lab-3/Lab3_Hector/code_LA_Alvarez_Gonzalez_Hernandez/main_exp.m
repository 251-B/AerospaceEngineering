%% Lab 3-4 - Compound double pendulum, Session 1 (experimental)
% Mechanics Applied to Aerospace Engineering (UC3M)
% Group LA: Alvarez Iglesias, Gonzalez Rodriguez, Hernandez Bejarano
% Needs track_data.mat (the tracked pivots). With video_crop.mp4 and
% pivot_pos.mat in the folder it tracks the video again and rewrites it.
% Base MATLAB only, no toolboxes needed.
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
g  = 9.81;     % gravity (m/s^2)
l1 = 0.300;    % length of bar 1 (m)
l2 = 0.300;    % length of bar 2 (m)
L1 = 0.247;    % pivot distance of bar 1 (m)
L2 = 0.247;    % pivot distance of bar 2 (m)
w  = 0.050;    % width (m)
m1 = 0.480;    % mass of bar 1 (kg)
m2 = 0.480;    % mass of bar 2 (kg)
R1 = L1/2;     % pivot 1 to G1 (m)
R2 = L2/2;     % pivot 2 to G2 (m)

%% Moments of inertia about G, rounded tips
% rectangle (l-w) x w plus two half discs of radius r = w/2
r  = w/2;
a1 = (l1 - w)/2;            % centre to flat side of the half disc
a2 = (l2 - w)/2;
d  = 4*r/(3*pi);            % centroid of a half disc from its flat side
Arect1 = (l1 - w)*w;  Arect2 = (l2 - w)*w;  Ahalf = pi*r^2/2;
mrect1 = m1*Arect1/(Arect1 + 2*Ahalf);  mh1 = m1*Ahalf/(Arect1 + 2*Ahalf);
mrect2 = m2*Arect2/(Arect2 + 2*Ahalf);  mh2 = m2*Ahalf/(Arect2 + 2*Ahalf);
I1 = mrect1*((l1 - w)^2 + w^2)/12 + 2*mh1*(r^2/2 + a1^2 + 2*a1*d);
I2 = mrect2*((l2 - w)^2 + w^2)/12 + 2*mh2*(r^2/2 + a2^2 + 2*a2*d);
fprintf('I1 = %.3e kg m^2, I2 = %.3e kg m^2 (thin bar m l^2/12 = %.3e kg m^2)\n', I1, I2, m1*l1^2/12);

%% Video tracking (from Track_Video_DoublePendulum_v2.m)
% the video is not delivered (only *.m and *.mat files), so the tracked
% positions are saved in track_data.mat and read from there
videoFile = 'video_crop.mp4';
smoothWin = 7;                  % Savitzky-Golay window (frames)
if isfile(videoFile)
    thrFrac   = [0.35 0.35 0.25];   % blue, red, green threshold over the calibration score
    blurSigma = 1.5;                % Gaussian blur (px)
    R_blue    = 25;                 % search radius around the blue pivot (px)
    ringHalf  = 35;                 % half width of the ring around the parent pivot (px)
    searchR   = [0 120 200];        % prediction window (px)
    minArea   = 15;                 % blobs smaller than this are ignored (px)
    markerCh  = [3 1 2];            % RGB channel of blue, red, green

    load('pivot_pos.mat', 'referenceFrame');
    pix   = referenceFrame.PivotPix;
    thr   = thrFrac .* referenceFrame.RefScore;
    ringR = [L1 L2] * referenceFrame.Resolution;   % expected bar lengths (px)

    vr = VideoReader(videoFile);
    frameRate = vr.FrameRate;
    H = vr.Height;
    W = vr.Width;
    [xx, yy] = meshgrid(1:W, 1:H);
    P      = nan(vr.NumFrames + 10, 2, 3);   % frame x [x y] x marker
    status = zeros(vr.NumFrames + 10, 3);    % 1 window, 2 full ring, 0 missed
    prev   = pix;
    lastK  = ones(3,1);
    vel    = zeros(3,2);
    k = 0;
    while hasFrame(vr)
        k = k + 1;
        frame = readFrame(vr);

        % blue (fixed pivot)
        S   = smoothScore(frame, markerCh(1), blurSigma);
        roi = (xx-pix(1,1)).^2 + (yy-pix(1,2)).^2 <= R_blue^2;
        [p, ok] = detectMarker(S, roi, thr(1), minArea);
        if ok
            P(k,:,1) = p;  status(k,1) = 1;  parent = p;
        else
            parent = pix(1,:);
        end

        % red, then green, each on a ring around its parent
        for m = 2:3
            S    = smoothScore(frame, markerCh(m), blurSigma);
            dPar = hypot(xx-parent(1), yy-parent(2));
            ring = abs(dPar - ringR(m-1)) <= ringHalf;
            pred = prev(m,:) + vel(m,:)*(k - lastK(m));
            rWin = searchR(m) + 0.5*norm(vel(m,:));
            win  = (xx-pred(1)).^2 + (yy-pred(2)).^2 <= rWin^2;
            [p, ok] = detectMarker(S, ring & win, thr(m), minArea);
            if ok
                status(k,m) = 1;
            else
                [p, ok] = detectMarker(S, ring, thr(m), minArea);
                if ok, status(k,m) = 2; end
            end
            if ok
                P(k,:,m) = p;
                if k > 1, vel(m,:) = (p - prev(m,:))/(k - lastK(m)); end
                prev(m,:) = p;  lastK(m) = k;
                parent = p;
            else
                parent = pred;
            end
        end
    end
    P = P(1:k,:,:);
    status = status(1:k,:);
    frame1 = read(VideoReader(videoFile), 1);   % for Figure 1
    save('track_data.mat', 'P', 'status', 'frameRate', 'H', 'frame1', 'referenceFrame');
else
    load('track_data.mat');
end
pix = referenceFrame.PivotPix;
nF = size(P, 1);
t = (0:nF-1)'/frameRate;   % time vector from the frames really read
fprintf('Video: %d frames at %.2f fps, %.2f s\n', nF, frameRate, t(end));
fprintf('Missed frames: blue %d, red %d, green %d (wide search: red %d, green %d)\n', ...
        sum(status(:,1)==0), sum(status(:,2)==0), sum(status(:,3)==0), sum(status(:,2)==2), sum(status(:,3)==2));

%% Positions in metres
P(:,2,:) = H - P(:,2,:);   % y up

% scale from the tracked blue-red distance
dRB = sqrt((P(:,1,2) - P(:,1,1)).^2 + (P(:,2,2) - P(:,2,1)).^2);
res = median(dRB, 'omitnan')/L1;
fprintf('Scale: first frame %.1f px/m, tracked %.1f px/m\n', referenceFrame.Resolution, res);

% fill missed frames, origin at the blue pivot
for m = 1:3
    P(:,:,m) = fillmissing(P(:,:,m), 'pchip', 1, 'EndValues', 'nearest');
end
origin = median(P(:,:,1), 1);
P = (P - origin)/res;

% initial angles from the first frame, before smoothing
theta1_0 = atan2(P(1,1,2) - P(1,1,1), -(P(1,2,2) - P(1,2,1)));
theta2_0 = atan2(P(1,1,3) - P(1,1,2), -(P(1,2,3) - P(1,2,2)));

% Savitzky-Golay smoothing
for m = 1:3
    P(:,:,m) = smoothdata(P(:,:,m), 1, 'sgolay', smoothWin);
end
xP2 = P(:,1,2);  yP2 = P(:,2,2);
xP3 = P(:,1,3);  yP3 = P(:,2,3);

% measured bar lengths
L1_trk = sqrt(xP2.^2 + yP2.^2);
L2_trk = sqrt((xP3 - xP2).^2 + (yP3 - yP2).^2);
fprintf('Measured L1 = %.4f +- %.4f m, L2 = %.4f +- %.4f m\n', mean(L1_trk), std(L1_trk), mean(L2_trk), std(L2_trk));

%% Angles and centres of mass
theta1 = unwrap(atan2(xP2, -yP2));
theta2 = unwrap(atan2(xP3 - xP2, -(yP3 - yP2)));
xG1 = xP2/2;           yG1 = yP2/2;
xG2 = (xP2 + xP3)/2;   yG2 = (yP2 + yP3)/2;
fprintf('Initial conditions: theta1(0) = %.4f rad (%.1f deg), theta2(0) = %.4f rad (%.1f deg)\n', ...
        theta1_0, theta1_0*180/pi, theta2_0, theta2_0*180/pi);
fprintf('Turns: theta1 from %.2f to %.2f rad, theta2 from %.2f to %.2f rad\n', min(theta1), max(theta1), min(theta2), max(theta2));

%% Velocities and energy
% central differences inside, one-sided at the ends
omega1 = gradient(theta1, t);
omega2 = gradient(theta2, t);
vxG1 = gradient(xG1, t);  vyG1 = gradient(yG1, t);
vxG2 = gradient(xG2, t);  vyG2 = gradient(yG2, t);

T1 = 0.5*I1*omega1.^2 + 0.5*m1*(vxG1.^2 + vyG1.^2);   % kinetic energy of bar 1
T2 = 0.5*I2*omega2.^2 + 0.5*m2*(vxG2.^2 + vyG2.^2);   % kinetic energy of bar 2
V1 = m1*g*yG1;                                         % potential energy of bar 1
V2 = m2*g*yG2;
T_tot = T1 + T2;
V_tot = V1 + V2;
E_tot = T_tot + V_tot;

% one-second averages to see the trend under the noise
nAvg = round(frameRate);
nSec = floor(nF/nAvg);
E_avg = zeros(1, nSec);  t_avg = zeros(1, nSec);
for i = 1:nSec
    E_avg(i) = mean(E_tot((i-1)*nAvg+1 : i*nAvg));
    t_avg(i) = mean(t((i-1)*nAvg+1 : i*nAvg));
end
fprintf('E(0) = %.4f J (T = %.4f J, V = %.4f J), mean E in the first second = %.4f J, in the last second = %.4f J\n', E_tot(1), T_tot(1), V_tot(1), E_avg(1), E_avg(end));
E_rest = -m1*g*R1 - m2*g*(L1 + R2);   % both bars hanging at rest
fprintf('Energy above rest: %.4f J in the first second, %.4f J in the last one (%.0f %% lost between the first and the last second)\n', ...
        E_avg(1) - E_rest, E_avg(end) - E_rest, 100*(E_avg(1) - E_avg(end))/(E_avg(1) - E_rest));
fprintf('Largest jump of E between two frames: %.4f J\n', max(abs(diff(E_tot))));
vG1 = sqrt(vxG1.^2 + vyG1.^2);   % speed of the centre of mass of bar 1
vG2 = sqrt(vxG2.^2 + vyG2.^2);
[vmax1, i1] = max(vG1);  [vmax2, i2] = max(vG2);
fprintf('Max speed: G1 %.2f m/s at t = %.2f s, G2 %.2f m/s at t = %.2f s\n', vmax1, t(i1), vmax2, t(i2));

%% Figure 1: first frame with the pivots
figure('Units', 'centimeters', 'Position', [2 2 17 9])
image(frame1); axis image off; hold on
plot(pix(:,1), pix(:,2), 'w-', 'LineWidth', 1.5)
plot(pix(1,1), pix(1,2), 'wo', 'MarkerSize', 10, 'LineWidth', 1.5)
plot(pix(2,1), pix(2,2), 'wo', 'MarkerSize', 10, 'LineWidth', 1.5)
plot(pix(3,1), pix(3,2), 'wo', 'MarkerSize', 10, 'LineWidth', 1.5)
text(pix(1,1) - 85, pix(1,2) + 45, '$P_1$', 'Color', 'w')
text(pix(2,1) + 25, pix(2,2) + 30, '$P_2$', 'Color', 'w')
text(pix(3,1) - 110, pix(3,2) + 10, '$P_3$', 'Color', 'w')
% axes of the reference frame at P1 (x right, y up; image rows grow downwards)
La = 0.08*res;                                 % arrow length, 0.08 m in px
yel = [1 0.9 0];
plot(pix(1,1)*[1 1], [pix(1,2) size(frame1,1)], '--', 'Color', yel, 'LineWidth', 1)   % downward vertical: theta = 0
quiver(pix(1,1), pix(1,2), La, 0, 0, 'Color', yel, 'LineWidth', 1.5, 'MaxHeadSize', 0.6)
quiver(pix(1,1), pix(1,2), 0, -La, 0, 'Color', yel, 'LineWidth', 1.5, 'MaxHeadSize', 0.6)
text(pix(1,1) + La + 8, pix(1,2) + 18, '$x$', 'Color', yel)
text(pix(1,1) + 10, pix(1,2) - La, '$y$', 'Color', yel)
text(pix(1,1) + 10, pix(1,2) + 1.6*La, '$\theta_1, \theta_2 = 0$', 'Color', yel)
exportgraphics(gcf, 'Fig_1.png', 'Resolution', 600)

%% Figure 2: angles and trajectories
figure('Units', 'centimeters', 'Position', [2 2 17 12])
subplot(2,3,[1 2 3])
% theta2 spans about 50 rad and theta1 about 4 rad, so two vertical axes
yyaxis left
plot(t, theta1, 'b'); ylabel('$\theta_1$ (rad)'); set(gca, 'YColor', 'b')
yyaxis right
plot(t, theta2, 'r'); ylabel('$\theta_2$ (rad)'); set(gca, 'YColor', 'r')
grid on; xlim([0 t(end)])
xlabel('$t$ (s)'); title('(a) Measured angles')

subplot(2,3,4)
plot(xP2, yP2, 'b'); hold on
plot(xG1, yG1, 'Color', [0 0.6 0.6]); grid on
plot(0, 0, 'ko', 'MarkerFaceColor', 'k')
axis equal; xlim([-0.55 0.55]); ylim([-0.55 0.55])
xlabel('$x$ (m)'); ylabel('$y$ (m)'); title('(b) Bar 1')

subplot(2,3,5)
plot(xP3, yP3, 'r'); hold on
plot(xG2, yG2, 'm'); grid on
plot(0, 0, 'ko', 'MarkerFaceColor', 'k')
axis equal; xlim([-0.55 0.55]); ylim([-0.55 0.55])
xlabel('$x$ (m)'); ylabel('$y$ (m)'); title('(c) Bar 2')

% P3 seen from P2, as in the course tracker: a circle of radius L2
subplot(2,3,6)
plot(xP3 - xP2, yP3 - yP2, 'r'); hold on
plot(0, 0, 'ko', 'MarkerFaceColor', 'k'); grid on
axis equal; xlim([-0.3 0.3]); ylim([-0.3 0.3])
xlabel('$x_{P_3} - x_{P_2}$ (m)'); ylabel('$y_{P_3} - y_{P_2}$ (m)'); title('(d) $P_3$ from $P_2$')
exportgraphics(gcf, 'Fig_2.png', 'Resolution', 600)

%% Figure 3: energy of the system and speed of the centres of mass
figure('Units', 'centimeters', 'Position', [2 2 17 14])
subplot(2,1,1)
plot(t, T_tot, 'b'); hold on
plot(t, V_tot, 'r')
plot(t, E_tot, 'k')
plot(t_avg, E_avg, 'ko', 'MarkerFaceColor', 'k'); grid on
xlim([0 t(end)])
xlabel('$t$ (s)'); ylabel('Energy (J)'); title('(a) Energy')
legend('$T$', '$V$', '$E = T + V$', '$E$, 1 s mean', 'Location', 'northeast', 'Orientation', 'horizontal')

subplot(2,1,2)
plot(t, vG1, 'Color', [0 0.6 0.6]); hold on
plot(t, vG2, 'm'); grid on
xlim([0 t(end)])
xlabel('$t$ (s)'); ylabel('$v$ (m/s)'); title('(b) Speed of the centres of mass')
legend('$G_1$', '$G_2$', 'Location', 'northeast', 'Orientation', 'horizontal')
exportgraphics(gcf, 'Fig_3.png', 'Resolution', 600)

%% Data for main_num.m
t_exp = t;  theta1_exp = theta1;  theta2_exp = theta2;
xP2_exp = xP2;  yP2_exp = yP2;  xP3_exp = xP3;  yP3_exp = yP3;
xG1_exp = xG1;  yG1_exp = yG1;  xG2_exp = xG2;  yG2_exp = yG2;
E_avg_exp = E_avg;  t_avg_exp = t_avg;
save('exp_data.mat', 't_exp', 'theta1_exp', 'theta2_exp', 'theta1_0', 'theta2_0', 'I1', 'I2', ...
     'xP2_exp', 'yP2_exp', 'xP3_exp', 'yP3_exp', 'xG1_exp', 'yG1_exp', 'xG2_exp', 'yG2_exp', ...
     'E_avg_exp', 't_avg_exp');

%% Functions of the course tracker (Track_Video_DoublePendulum_v2.m)
% imgaussfilt, bwconncomp and regionprops written with basic functions,
% same filter size, padding and blob choice, so the code runs without toolboxes
function S = smoothScore(frame, ch, sigma)
    % how much channel ch exceeds the other two, blurred
    f = single(frame);
    o = setdiff(1:3, ch);
    S = f(:,:,ch) - max(f(:,:,o(1)), f(:,:,o(2)));
    h = ceil(2*sigma);                       % filter size 2*ceil(2*sigma)+1, as imgaussfilt
    g = exp(-(-h:h).^2/(2*sigma^2));
    g = g/sum(g);
    [nr, nc] = size(S);
    Sp = S([ones(1,h) 1:nr nr*ones(1,h)], [ones(1,h) 1:nc nc*ones(1,h)]);   % replicate padding
    S = conv2(g, g, Sp, 'valid');
end

function [pos, ok] = detectMarker(S, roi, thr, minArea)
    % blob (8-connected) with the largest total score inside roi, weighted centroid [x y]
    pos = [NaN NaN];  ok = false;
    idx = find(S > thr & roi);
    if isempty(idx), return; end
    [r, c] = ind2sub(size(S), idx);
    lab = zeros(numel(idx), 1);  n = 0;
    for i = 1:numel(idx)
        if lab(i), continue; end
        n = n + 1;  lab(i) = n;  queue = i;
        while ~isempty(queue)
            j = queue(end);  queue(end) = [];
            nb = find(~lab & abs(r - r(j)) <= 1 & abs(c - c(j)) <= 1);
            lab(nb) = n;  queue = [queue; nb];
        end
    end
    w = S(idx);
    best = 0;
    for b = 1:n
        in = lab == b;
        if sum(in) < minArea, continue; end
        if sum(w(in)) > best
            best = sum(w(in));
            pos = [sum(c(in).*w(in)) sum(r(in).*w(in))]/best;
        end
    end
    ok = best > 0;
end
