% -------------------------------------------------------------------------
% Script Objective: Double Pendulum Motion Video Pre-Processing
% Author: Rodrigo Castellanos
% Subject: Mechanics Applied to Aerospace Engineering
% Bachelor Program: Aerospace Engineering
% University: Universidad Carlos III de Madrid
%
% Description:
% This script pre-processes a video of a double pendulum system. It allows
% the user to choose a region of interest and to select the initial time
% instant and final time instant.
% -------------------------------------------------------------------------

% Routine 1: Load the original video, crop frames, and save as a new video
clear; close all; clc;
% Load the original video file
originalVideoFile = 'testvideo.mp4'; % Replace with your video filename
croppedVideoFile = 'video_crop.avi'; % Specify the output filename 'MPEG-4'
v = VideoReader(originalVideoFile);

frameRate = v.FrameRate;

% Move to the last frame to let the user select the area of interest
v.CurrentTime = v.Duration-1/frameRate; % Set to the last frame
lastFrame = readFrame(v);

% Display the last frame and let the user select the area of interest (AOI)
figure;
imshow(lastFrame, 'InitialMagnification', 'fit');
title('Select the Area of Interest (AOI) by drawing a rectangle');
aoi = round(getrect); % User-defined AOI [x, y, width, height]
close;

% Obtain frame rate and prompt the user to input the start and end times
frameRate = v.FrameRate;
startTime = input('Enter the start time (in seconds) to begin cropping: ');
endTime = input('Enter the end time (in seconds) to stop cropping: ');

% Validate that the end time is within the video duration
if endTime > v.Duration
    error('End time exceeds the duration of the video.');
end
if endTime <= startTime
    error('End time must be greater than the start time.');
end

% Identify the frame indices for the start and end times
startFrame = round(startTime * frameRate);
endFrame = round(endTime * frameRate);

% Set the video reader to the start frame
v.CurrentTime = startFrame / frameRate;

% Create the output video writer for the cropped video
outputVideo = VideoWriter(croppedVideoFile, 'Motion JPEG AVI'); % you can also use a different video format 'MPEG-4'
outputVideo.FrameRate = frameRate;
open(outputVideo);

% Crop and save each frame within the specified time range
while hasFrame(v) && (v.CurrentTime <= endTime)
    frame = readFrame(v);
    croppedFrame = imcrop(frame, aoi); % Crop the frame based on the selected AOI
    croppedFrame = imrotate(croppedFrame, 180); % Rotate the video 180 deg. (if needed)
    writeVideo(outputVideo, croppedFrame); % Write the cropped frame to the new video
end

% Close the video writer
close(outputVideo);

disp('Cropped video has been saved');
