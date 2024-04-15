clear;
close all;
ImRGB=imread("vasarely.bmp");

ImHSV=rgb2hsv(ImRGB);
ImBIN=imbinarize(ImHSV,"adaptive",Sensitivity=0.8);
ImBIN=ImBIN(:,:,1);
ImBIN=imcomplement(ImBIN);


CC = bwconncomp(ImBIN, 8);
labeled = labelmatrix(CC);
props = regionprops(CC, 'Centroid', 'MajorAxisLength');
centers = cat(1, props.Centroid);
majoraxes = cat(1, props.MajorAxisLength);
[xq,yq]=meshgrid(0:20:1000,0:20:1000);
vq=griddata(centers(:,1), centers(:,2), majoraxes,xq,yq);
c = hot(25);
colormap(c);
surf(xq,yq,vq);


