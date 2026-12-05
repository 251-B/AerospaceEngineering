%% Lab 3-4 - Video preparation (run once, before main_exp.m)
% Crops the original video from the release to the end and finds the
% three pivots on the first frame. Same idea as video_preproc.m, but the
% crop, the start frame and the pivots are fixed here (no getrect or ginput).
clear; clc; close all;

originalVideo = 'G46-LA-3MM.mp4';
aoi        = [381 1 1150 960];   % [x y width height] in pixels
firstFrame = 53;                  % first frame after the release
L1 = 0.247;                       % pivot distance of bar 1 (m)
L2 = 0.247;                       % pivot distance of bar 2 (m)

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

% pivots on the first cropped frame, approximate positions read from the frame
v = VideoReader('video_crop.mp4');
frame = readFrame(v);
guess = [952 390; 1214 338; 1350 122] - [aoi(1)-1 0];
ch = [3 1 2];                     % blue, red, green channels
[xx, yy] = meshgrid(1:size(frame,2), 1:size(frame,1));
f = single(frame);
pix = zeros(3,2);
refScore = zeros(1,3);
for i = 1:3
    o = setdiff(1:3, ch(i));
    g = exp(-(-4:4).^2/(2*1.5^2)); g = g/sum(g);   % Gaussian blur, sigma 1.5 px
    S = conv2(g, g, f(:,:,ch(i)) - max(f(:,:,o(1)), f(:,:,o(2))), 'same');
    near = (xx-guess(i,1)).^2 + (yy-guess(i,2)).^2 <= 25^2;
    mask = near & S > 0.5*max(S(near));
    pix(i,:) = [sum(xx(mask).*S(mask)) sum(yy(mask).*S(mask))] / sum(S(mask));
    disk = (xx-pix(i,1)).^2 + (yy-pix(i,2)).^2 <= 6^2;
    sv = sort(S(disk));
    refScore(i) = sv(round(0.75*numel(sv)));   % 75th percentile, as the tracker
end
d1 = norm(pix(2,:) - pix(1,:));
d2 = norm(pix(3,:) - pix(2,:));

referenceFrame.PivotPix   = pix;
referenceFrame.RefScore   = refScore;
referenceFrame.Resolution = mean([d1/L1, d2/L2]);
save('pivot_pos.mat', 'referenceFrame');
fprintf('Pivots (px): blue [%.1f %.1f], red [%.1f %.1f], green [%.1f %.1f]\n', pix');
fprintf('Colour scores: %.0f %.0f %.0f, scale %.1f px/m\n', refScore, referenceFrame.Resolution);
