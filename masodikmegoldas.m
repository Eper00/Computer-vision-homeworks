img=imread("arc2.jpg");
MouthDetect = vision.CascadeObjectDetector('Mouth','MergeThreshold',300);
BB1=step(MouthDetect,img);
subimg = imcrop(img,BB1);
subimgflip=flip(subimg,1);
permaimg=img;
s1=size(img);
s2=size(subimg);
permaimg(BB1(2):s2(1)+BB1(2)-1,BB1(1):s2(2)+BB1(1)-1,:)=subimgflip;


EyeDetect = vision.CascadeObjectDetector('EyePairSmall');
BB2=step(EyeDetect,img);
subimg = imcrop(img,BB2);
subimgflip=flip(subimg,1);
s1=size(img);
s2=size(subimg);
permaimg(BB2(2):s2(1)+BB2(2)-1,BB2(1):s2(2)+BB2(1)-1,:)=subimgflip;

subplot(1,2,1);
imshow(flip(permaimg,1));
subplot(1,2,2);
imshow(permaimg);

