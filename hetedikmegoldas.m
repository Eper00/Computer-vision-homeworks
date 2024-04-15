clear;
close all;
vid = VideoReader('M6_Motorway_Traffic.mp4');
vout = VideoWriter('Result_diff', 'MPEG-4');
open(vout);
h = fspecial('log',7,2);
prev2_frameGray = double(rgb2gray(readFrame(vid)));
prev1_frameGray = double(rgb2gray(readFrame(vid)));

for i =1:10
frameGray = double(rgb2gray(readFrame(vid)));
grayscale_sum = prev2_frameGray - 2*prev1_frameGray + frameGray;
grayscale_sum =imfilter(grayscale_sum ,h);
BW = edge(grayscale_sum,'zerocross',0.05);
BW = bwareaopen(BW,10);
writeVideo(vout,double(BW));
prev2_frameGray = prev1_frameGray;
prev1_frameGray = frameGray;

end
close(vout)