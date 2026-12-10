%% Lab 3-4 - Video preparation (run once, before main_exp.m)
% Crops the original video from the release to the end and finds the
% three pivots on the first frame. Same idea as video_preproc.m, but the
% crop, the start frame and the pivots are fixed here (no getrect or ginput).
% Needs the original video. Only *.m and *.mat files are delivered, so the
% videos are not included and main_exp.m reads track_data.mat instead.
clear; clc; close all;

originalVideo = 'G46-LA-3MM.mp4';
aoi        = [381 1 1150 960];   % [x y width height] in pixels
firstFrame = 53;                  % first frame after the release
L1 = 0.247;                       % pivot distance of bar 1 (m)
L2 = 0.247;                       % pivot distance of bar 2 (m)

if ~isfile(originalVideo)
    fprintf('%s is not included; main_exp.m reads the tracked pivots from track_data.mat.\n', originalVideo);
    return
end

% frame times of the original video
v = VideoReader(originalVideo);
k = 0;
while hasFrame(v)
    k = k + 1;
    tOrig(k) = v.CurrentTime;
    readFrame(v);
end
dtOrig = diff(tOrig);
fprintf('Original video: %d frames, %.3f fps, dt from %.6f to %.6f s\n', k, v.FrameRate, min(dtOrig), max(dtOrig));

% cropped video, from the release to the end (no rotation needed)
v = VideoReader(originalVideo);
out = VideoWriter('video_crop.mp4', 'MPEG-4');
out.FrameRate = v.FrameRate;
out.Quality = 95;
open(out);
k = 0;
while hasFrame(v)
    k = k + 1;
    frame = readFrame(v);
    if k >= firstFrame
        writeVideo(out, frame(aoi(2):aoi(2)+aoi(4)-1, aoi(1):aoi(1)+aoi(3)-1, :));
    end
end
close(out);

% pivots on the first cropped frame, as get_ReferenceFrame of the tracker:
% approximate positions read from the frame, refined to the colour centroid
v = VideoReader('video_crop.mp4');
frame = readFrame(v);
guess = [952 390; 1214 338; 1350 122] - [aoi(1)-1 aoi(2)-1];
ch = [3 1 2];                     % blue, red, green channels
calRadius = 6;                    % radius to measure the marker colour (px)
[xx, yy] = meshgrid(1:size(frame,2), 1:size(frame,1));
pix = guess;
refScore = zeros(1,3);
for i = 1:3
    S   = smoothScore(frame, ch(i), 1.5);
    roi = (xx-pix(i,1)).^2 + (yy-pix(i,2)).^2 <= (3*calRadius)^2;
    [p, ok] = detectMarker(S, roi, 0.5*max(S(roi)), 1);
    if ok, pix(i,:) = p; end
    disk = (xx-pix(i,1)).^2 + (yy-pix(i,2)).^2 <= calRadius^2;
    sv = sort(S(disk));
    refScore(i) = sv(max(1, round(0.75*numel(sv))));   % 75th percentile
end
d1 = norm(pix(2,:) - pix(1,:));
d2 = norm(pix(3,:) - pix(2,:));

referenceFrame.PivotPix   = pix;
referenceFrame.RefScore   = refScore;
referenceFrame.Resolution = mean([d1/L1, d2/L2]);
save('pivot_pos.mat', 'referenceFrame');
fprintf('Pivots (px): blue [%.1f %.1f], red [%.1f %.1f], green [%.1f %.1f]\n', pix');
fprintf('Colour scores: %.0f %.0f %.0f, scale %.1f px/m\n', refScore, referenceFrame.Resolution);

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
