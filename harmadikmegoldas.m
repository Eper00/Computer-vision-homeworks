clc;
close all;
clear;
% A bementi kép és a referencia gyűrődés beolvasása:
origin=imread("Tucan.jpg");
gyurodes=imread("Gyurodesek.jpg");
s=size(origin);
% A gyűrődés átméretezése
gyurodes=imresize(gyurodes,[s(1),s(2)]);
gyurodes=gyurodes(:,:,:)-100;
retroRGB=origin;
retroRGB=imfuse(gyurodes,retroRGB,'blend');
% Az eredeti kép színcsatornái kiválasztása
inputRed=retroRGB(:,:,1);
inputGreen=retroRGB(:,:,2);
inputBlue=retroRGB(:,:,3);
% Majd a kimeneti színcsatornák átskálázása
outputRed = (inputRed * .393) + (inputGreen *.769) + (inputBlue * .189);
outputGreen = (inputRed * .349) + (inputGreen *.686) + (inputBlue * .168);
outputBlue = (inputRed * .272) + (inputGreen *.534) + (inputBlue * .131);
retroRGB = uint8(cat(3, outputRed, outputGreen, outputBlue));
% A HSV színtérbe áttérünk hogy a képkeretet megvalósítsuk
retroHSV=rgb2hsv(retroRGB);
[H,S,V]=imsplit(retroHSV);
dist=0;
reference=[s(1)/2 s(2)/2];
% A távolsággal arányosan sötéttebbé tesszük a képet, így kialakítva egy
% keretet neki
for i=1:s(1)
 for j=1:s(2)
 dist=sqrt((reference(1)-i)^2+(reference(2)-j)^2)/(sqrt(s(1)^2+s(2)^2)*0.65);
 retroHSV(i,j,3)=V(i,j)-dist;
 end
end


retroRGB=hsv2rgb(retroHSV);
% Egy enyhe zajjal szennyezük az eredeti képet
retroRGB=imnoise(retroRGB,"gaussian",0,0.001);
% Adjunk hozzá egy keretet


retroRGB=uint8(retroRGB(:,:,:)*255); %??????? de műkődik
% Valszeg a HSV2RGB fent nem műkődik rendesen valamiért...
keretRGB=imread("keret.jpg");
keretRGB=imresize(keretRGB,[s(1)+2*s(1)/10,s(2)+3*s(2)/10]);
keretRGB(1*s(1)/10:s(1)+1*s(1)/10-1,1.5*s(2)/10:s(2)+1.5*s(2)/10-1,:)=retroRGB;



subplot(1,2,1);
imshow(origin);
subplot(1,2,2);
imshow(keretRGB);
