clear;
I=imread("ref.png");
imagesize=size(I);
Raw=imrotate(I,5,"bilinear","crop");
Raw=im2gray(Raw);
F=fftshift(fft2(Raw));
F=real(log(F));
colormap("gray");
F=medfilt2(F);
F=imgaussfilt(F,1);
Bw=edge(F,"prewitt");
[H,T,R]=hough(Bw);
peaks= houghpeaks(H,100);
lines=houghlines(Bw,T,R,peaks);
allangles=[lines.theta];
[~,s]=size(allangles);
relevantangles=zeros(1,s);
j=1;

for i=1:s
    if  abs(allangles(i))<=45
        relevantangles(j)=allangles(i);
        j=j+1;
    end
end

angle=0;
maxvalue=max(relevantangles);
minvalue=min(relevantangles);
if abs(minvalue)>maxvalue
    angle=minvalue;
else
    angle=maxvalue;
end

Im=imrotate(Raw,angle,"bilinear","crop");
Im= imbinarize(Im,'adaptive','ForegroundPolarity','dark','Sensitivity',0.4);

Im=imcomplement(Im);

verticalProfile = sum(Im, 2);
rows=size(verticalProfile);


maxvertical=max(verticalProfile);
verticalProfile=verticalProfile/maxvertical;


sorok={};
toggle=0;
Imsorok=[];
for i=1:imagesize(1)
    if verticalProfile(i)>0.1
        Imsorok = cat(1, Imsorok, Im(i, :, :));
        toggle=1;
        
    else
        if toggle==1
        sorok{end+1}=Imsorok;
        end
        toggle=0;
        Imsorok=[];
    end
end


rowssize = numel(sorok); 
betuk={};
Imbetuk=[];
horizontalProfile = cell(1, rowssize);  
for i = 1:rowssize
    horizontalProfile{i} = sum(sorok{i}, 1);
    maxhorizontal = max(horizontalProfile{i});
    horizontalProfile{i} = horizontalProfile{i} / maxhorizontal;


end
    
Imbetuk=[];
betuk={};
toggle=0;
for i=1:rowssize
    for j=1:imagesize(2)
        if horizontalProfile{i}(j)>0.01
            Imbetuk = cat(2, Imbetuk, sorok{i}(:, j, :));
                 toggle=1;
        
        else
            if toggle==1
            betuk{end+1}=Imbetuk;
            end
            Imbetuk=[];
            toggle=0;
       end

    end 
    Imbetuk=[];
    toggle=0;
end
toBeRemoved = [];
for i = 1:numel(betuk)
    S = sum(betuk{i}(:));
    s = size(betuk{i});
    Product = s(1) * s(2);
    if S / Product < 0.2 || S / Product > 0.8  
        toBeRemoved(end+1) = i;
    end
end
betuk(toBeRemoved) = [];


%subplot(2,3,1);
%imshow(Raw);
%subplot(2,3,2);
%imshow(Im);
%subplot(2,3,3);
%barh(verticalProfile);
%subplot(2,3,4);
%imshow(sorok{10});
%subplot(2,3,5);
%bar(horizontalProfile{10});
%subplot(2,3,6);
%imshow(betuk{21});








