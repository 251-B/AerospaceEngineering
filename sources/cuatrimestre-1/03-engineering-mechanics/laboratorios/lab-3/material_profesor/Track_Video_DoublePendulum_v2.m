% -------------------------------------------------------------------------
% Script Objective: Double Pendulum Motion Tracking
% Author: Rodrigo Castellanos
% Subject: Mechanics Applied to Aerospace Engineering
% University: Universidad Carlos III de Madrid
%
%
% Requires: Image Processing Toolbox (imgaussfilt, bwconncomp, regionprops)
% -------------------------------------------------------------------------

close all; clear; clc;

%--------------------------------------------------------------------------
%                           PLAY WITH THIS:
flag.get_RF = 1;        % 1 = click the pivots on frame 1 (calibration)
Lp1 = 0.297;            % [m] length of pendulum 1 between pivots (L1)
Lp2 = 0.297;            % [m] length of pendulum 2 between pivots (L2)
videoFile = 'video_crop.avi'; % Path to the cropped video with extension 'MPEG-4'
LastFrame = [];        % last frame to animate ([] = whole video)

% Tracking parameters. They are RELATIVE, so they transfer between videos.
trk.thrFrac       = [0.35 0.35 0.25]; % Blue, Red, Green: fraction of the calibrated
                                      % colour score a pixel must exceed
                                      % (lower for green: blur dilutes it)
trk.blurSigma     = 1.5;  % [px] Gaussian smoothing of the score image
trk.R_blue        = 25;   % [px] search radius around the fixed (blue) pivot
trk.ringHalfWidth = 35;   % [px] half-width of the annulus around the parent pivot
trk.searchR       = [0 120 200]; % [px] base radius of prediction window (-, red, green)
trk.minArea       = 15;   % [px] blobs smaller than this are ignored
trk.calRadius     = 6;    % [px] radius used to measure the marker colour at calibration
trk.smoothWin     = 7;    % [frames] Savitzky-Golay window (odd). 0 = no smoothing
%--------------------------------------------------------------------------

markerName = {'Blue','Red','Green'};
markerCh   = [3 1 2];    % RGB channel that identifies each marker

v = VideoReader(videoFile);
frameRate = v.FrameRate;
nF = v.NumFrames;
H  = v.Height;
W  = v.Width;
timeVector = (0:nF-1).' / frameRate;

%% Reference Frame / calibration
if flag.get_RF
    referenceFrame = get_ReferenceFrame(read(v,1), Lp1, Lp2, markerCh, trk);
    save('pivot_pos.mat',"referenceFrame");
else
    load('pivot_pos.mat','referenceFrame')
    if ~isfield(referenceFrame,'RefScore')
        error('pivot_pos.mat was created by the old script. Run once with flag.get_RF = 1.');
    end
end
pix      = referenceFrame.PivotPix;           % 3x2 clicked positions, image coordinates
thr      = trk.thrFrac .* referenceFrame.RefScore;
ringR    = [Lp1 Lp2] * referenceFrame.Resolution;   % [px] expected arm lengths

%% Tracking loop
[xx,yy] = meshgrid(1:W, 1:H);
P      = nan(nF, 2, 3);   % frame x [x y] x marker (image coordinates, y down)
status = zeros(nF, 3);    % 1 = found in prediction window, 2 = found in full ring, 0 = missed

prev   = pix;             % last known positions
lastK  = ones(3,1);       % frame of last detection
vel    = zeros(3,2);      % [px/frame]

vr = VideoReader(videoFile);
k  = 0;
fprintf('Tracking %d frames...\n', nF);
while hasFrame(vr)
    k = k + 1;
    frame = readFrame(vr);

    % --- Blue (fixed pivot) ---
    S   = smoothScore(frame, markerCh(1), trk.blurSigma);
    roi = (xx-pix(1,1)).^2 + (yy-pix(1,2)).^2 <= trk.R_blue^2;
    [p, ok] = detectMarker(S, roi, thr(1), trk.minArea);
    if ok
        P(k,:,1) = p;  status(k,1) = 1;  parent = p;
    else
        parent = pix(1,:);               % fixed pivot: fall back to calibration
    end

    % --- Red, then Green (each searched around its parent) ---
    for m = 2:3
        S    = smoothScore(frame, markerCh(m), trk.blurSigma);
        dPar = hypot(xx-parent(1), yy-parent(2));
        ring = abs(dPar - ringR(m-1)) <= trk.ringHalfWidth;

        pred = prev(m,:) + vel(m,:) * (k - lastK(m));
        rWin = trk.searchR(m) + 0.5*norm(vel(m,:));
        win  = (xx-pred(1)).^2 + (yy-pred(2)).^2 <= rWin^2;

        [p, ok] = detectMarker(S, ring & win, thr(m), trk.minArea);
        if ok
            status(k,m) = 1;
        else
            [p, ok] = detectMarker(S, ring, thr(m), trk.minArea);   % wider search
            if ok, status(k,m) = 2; end
        end

        if ok
            P(k,:,m) = p;
            if k > 1, vel(m,:) = (p - prev(m,:)) / (k - lastK(m)); end
            prev(m,:) = p;  lastK(m) = k;
            parent = p;
        else
            parent = pred;   % keep the chain alive with the prediction
        end
    end
end
nF = k;  P = P(1:nF,:,:);  status = status(1:nF,:);  timeVector = timeVector(1:nF);

for m = 1:3
    fprintf('%-5s pivot: missed %3d / %d frames, %3d recovered with wide search\n', ...
        markerName{m}, sum(status(:,m)==0), nF, sum(status(:,m)==2));
end

%% Post-processing
% Flip to physical frame (Y up)
P(:,2,:) = H - P(:,2,:);

% Resolution from tracked Blue-Red distance (median over all frames)
dRB_px  = vecnorm(P(:,:,2) - P(:,:,1), 2, 2);
resTrk  = median(dRB_px, 'omitnan') / Lp1;
fprintf('\nResolution: clicked %.1f px/m  |  tracked %.1f px/m  (%.1f %% diff)\n', ...
    referenceFrame.Resolution, resTrk, 100*(resTrk/referenceFrame.Resolution-1));
res = resTrk;

% Fill gaps (shape-preserving, no overshoot like 'spline')
for m = 1:3
    P(:,:,m) = fillmissing(P(:,:,m), 'pchip', 1, 'EndValues', 'nearest');
end

% Origin at the (fixed) blue pivot. The median is used instead of the
% per-frame position, so blue-pivot detection noise is not injected into
% the other two trajectories.
origin = median(P(:,:,1), 1);
P = P - origin;

% Savitzky-Golay smoothing (base MATLAB, preserves peaks better than movmean)
if trk.smoothWin > 2
    for m = 1:3
        P(:,:,m) = smoothdata(P(:,:,m), 1, 'sgolay', trk.smoothWin);
    end
end

P = P / res;   % [m]
x_pivot_1 = P(:,1,1);  y_pivot_1 = P(:,2,1);
x_pivot_2 = P(:,1,2);  y_pivot_2 = P(:,2,2);
x_pivot_3 = P(:,1,3);  y_pivot_3 = P(:,2,3);

% Image axes in metres, consistent with the origin above
xAxis = ((1:W) - origin(1)) / res;
yAxis = ((H - (1:H)) - origin(2)) / res;      % row 1 = top of image

%% Plotting (animation)
%--------------------------------------------------------------------------
%                           PLAY WITH THIS:
savevideo = 0;   % 1 to save a video
ntsteps   = 20;  % number of time steps for the trailing trajectory
%--------------------------------------------------------------------------
figure(1111); clf;
if savevideo
    outputVideo = VideoWriter('pivot_trajectory_animation.avi', 'Motion JPEG AVI'); % 'MPEG-4'
    outputVideo.FrameRate = frameRate;
    open(outputVideo);
end
if isempty(LastFrame), LastFrame = nF; end
LastFrame = min(LastFrame, nF);

vr = VideoReader(videoFile);
axLim = [xAxis(1), xAxis(end), yAxis(end), yAxis(1)];
for k = 1:LastFrame
    frame = readFrame(vr);
    idx   = max(1, k-ntsteps):k;
    if k == LastFrame
        idx = 1:k; 
    end

    subplot(3, 3, [1,2,4,5,7,8]);
    imagesc(xAxis, yAxis, frame); set(gca, 'YDir', 'normal');
    axis equal; axis(axLim); hold on;
    plot(x_pivot_2(idx), y_pivot_2(idx), 'r', 'LineWidth', 0.5);
    plot(x_pivot_3(idx), y_pivot_3(idx), 'g', 'LineWidth', 0.5);
    plot([x_pivot_1(k) x_pivot_2(k) x_pivot_3(k)], ...
         [y_pivot_1(k) y_pivot_2(k) y_pivot_3(k)], 'w-', 'LineWidth', 1);
    plot(x_pivot_1(k), y_pivot_1(k), 'bo', 'MarkerFaceColor', 'b');
    plot(x_pivot_2(k), y_pivot_2(k), 'ro', 'MarkerFaceColor', 'r');
    plot(x_pivot_3(k), y_pivot_3(k), 'go', 'MarkerFaceColor', 'g');
    hold off;
    xlabel('X (m)'); ylabel('Y (m)');
    title(sprintf('Frame %d   -   Time %.2f s', k, (k-1)/frameRate));

    subplot(3, 3, 3);
    plot(x_pivot_2(idx), y_pivot_2(idx), 'r', 'LineWidth', 0.5); hold on;
    plot(x_pivot_2(k), y_pivot_2(k), 'ro', 'MarkerFaceColor', 'r'); hold off;
    axis equal; axis(axLim); xlabel('X (m)'); ylabel('Y (m)'); grid on; grid minor;

    subplot(3, 3, 6);
    plot(x_pivot_3(idx), y_pivot_3(idx), 'g', 'LineWidth', 0.5); hold on;
    plot(x_pivot_3(k), y_pivot_3(k), 'go', 'MarkerFaceColor', 'g'); hold off;
    axis equal; axis(axLim); xlabel('X (m)'); ylabel('Y (m)'); grid on; grid minor;

    subplot(3, 3, 9);
    plot(x_pivot_3(idx)-x_pivot_2(idx), y_pivot_3(idx)-y_pivot_2(idx), 'k', 'LineWidth', 0.5); hold on;
    plot(x_pivot_3(k)-x_pivot_2(k), y_pivot_3(k)-y_pivot_2(k), 'ko', 'MarkerFaceColor', 'k'); hold off;
    axis equal; axis([-1 1 -1 1]*Lp2*1.2);
    xlabel('X-X_{red} (m)'); ylabel('Y-Y_{red} (m)'); grid on; grid minor;

    if savevideo
        writeVideo(outputVideo, getframe(gcf));
    else
        pause(1/frameRate)
    end
end
if savevideo
    close(outputVideo);
    disp('Animation saved as pivot_trajectory_animation.avi');
end

clear frame vr v xx yy S roi ring win dPar outputVideo

%% Diagnostics: arm lengths should be constant
L1_trk = hypot(x_pivot_2-x_pivot_1, y_pivot_2-y_pivot_1);
L2_trk = hypot(x_pivot_3-x_pivot_2, y_pivot_3-y_pivot_2);
fprintf('Arm length L1: %.4f +- %.4f m (nominal %.3f)\n', mean(L1_trk), std(L1_trk), Lp1);
fprintf('Arm length L2: %.4f +- %.4f m (nominal %.3f)\n', mean(L2_trk), std(L2_trk), Lp2);

figure(2222); clf;
subplot(2,1,1);
plot(timeVector, L1_trk, 'r', timeVector, L2_trk, 'g'); hold on;
yline(Lp1, 'k--'); grid on;
ylabel('Arm length (m)'); legend('L_1 tracked','L_2 tracked','nominal');
title('Tracking quality: arm lengths should be constant');
subplot(2,1,2);
stairs(timeVector, status(:,2), 'r'); hold on; stairs(timeVector, status(:,3)+0.05, 'g');
yticks([0 1 2]); yticklabels({'missed','window','full ring'}); grid on;
xlabel('Time (s)'); ylabel('Detection');

%% Auxiliary Functions
function S = colourScore(frame, ch)
% Colour excess: how much channel ch exceeds the strongest of the other two.
% ~0 for grey/black/white (background, aluminium arms, specular glare),
% large only for saturated pixels of the wanted colour.
f = single(frame);
o = setdiff(1:3, ch);
S = f(:,:,ch) - max(f(:,:,o(1)), f(:,:,o(2)));
end

function S = smoothScore(frame, ch, sigma)
S = colourScore(frame, ch);
if sigma > 0, S = imgaussfilt(S, sigma); end
end

function [pos, ok] = detectMarker(S, roi, thr, minArea)
% Keeps the connected blob with the largest total score inside roi and
% returns its score-weighted centroid [x y] (image coordinates).
pos = [NaN NaN];  ok = false;
cc  = bwconncomp((S > thr) & roi);
if cc.NumObjects == 0, return; end
st   = regionprops(cc, max(S,0), 'WeightedCentroid', 'Area', 'PixelValues');
mass = arrayfun(@(s) sum(s.PixelValues), st);
mass([st.Area] < minArea) = 0;
[mMax, i] = max(mass);
if mMax <= 0, return; end
pos = st(i).WeightedCentroid;
ok  = true;
end

function referenceFrame = get_ReferenceFrame(frame, Lp1, Lp2, markerCh, trk)
% Click Blue, Red, Green pivots on the first frame. Stores their pixel
% positions, a first resolution estimate and the reference colour score
% of each marker (used to set thresholds automatically).
[H, W, ~] = size(frame);

disp_frame = frame;                            % brightened copy only for display
mu = mean(disp_frame, "all");
disp_frame(disp_frame < mu) = mu;

figure; imshow(disp_frame, 'InitialMagnification', 'fit');
names = {'Pivot Point 1 (Blue)', 'Pivot Point 2 (Red)', 'Pivot Point 3 (Green)'};
pix = zeros(3,2);
for i = 1:3
    title(['Click the centre of ' names{i}]);
    [pix(i,1), pix(i,2)] = ginput(1);
end
close;

% Refine each click to the colour centroid (removes click error)
[xx, yy] = meshgrid(1:W, 1:H);
refScore = zeros(1,3);
pivotColors = zeros(3,3);
for i = 1:3
    S   = smoothScore(frame, markerCh(i), trk.blurSigma);
    roi = (xx-pix(i,1)).^2 + (yy-pix(i,2)).^2 <= (3*trk.calRadius)^2;
    sv  = S(roi);
    [p, ok] = detectMarker(S, roi, 0.5*max(sv), 1);
    if ok, pix(i,:) = p; end
    disk = (xx-pix(i,1)).^2 + (yy-pix(i,2)).^2 <= trk.calRadius^2;
    sv = sort(S(disk));                          % 75th percentile without Statistics Toolbox
    refScore(i) = sv(max(1, round(0.75*numel(sv))));
    for c = 1:3
        ch = frame(:,:,c);  pivotColors(i,c) = mean(single(ch(disk)));
    end
    if refScore(i) < 20
        warning('%s: weak colour contrast (score %.0f). Check the click / lighting.', names{i}, refScore(i));
    end
end

d1 = norm(pix(2,:) - pix(1,:));
d2 = norm(pix(3,:) - pix(2,:));
resolution = mean([d1/Lp1, d2/Lp2]);

referenceFrame.PivotPix    = pix;                       % image coords (y down)
referenceFrame.Center      = [pix(1,1), H - pix(1,2)];  % physical coords (y up), as before
referenceFrame.Resolution  = resolution;
referenceFrame.RefScore    = refScore;
referenceFrame.PivotColors = pivotColors;

fprintf('Pivots (px): Blue [%.1f %.1f]  Red [%.1f %.1f]  Green [%.1f %.1f]\n', pix.');
fprintf('Colour scores: Blue %.0f  Red %.0f  Green %.0f\n', refScore);
fprintf('Resolution from clicks: %.1f px/m\n', resolution);
end
