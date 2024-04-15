clear;
close all;

I1 = imread('lolap_A.png');
I2 = imread('lolap_B.png');
I2=imresize(I2,[size(I1,1) size(I1,2)],"nearest");


talalaterteket =zeros(1,10);

I_gr = rgb2gray(I1);
I_edge = edge(I_gr, 'canny');

ring = imfill(I_edge,'holes');

SE = strel("disk",20);

I2_BW = (I2(:,:,1)>245)&(I2(:,:,2)>245)&(I2(:,:,3)>245);
I2_BW = bwareaopen(imfill(I2_BW,'holes'),5);


statshots = regionprops(I2_BW, "Centroid", "MajorAxisLength",...
"MinorAxisLength");
diameters = mean([statshots.MajorAxisLength statshots.MinorAxisLength]);
radii = diameters/2;
base = zeros(size(I2_BW));
shots = insertShape(base, "FilledCircle",...
[vertcat(statshots.Centroid) radii*ones(size(statshots))],...
Color=[1 1 1], Opacity=1, SmoothEdges=false);

circularities=[];
results=zeros(1,10);
threshold=0.85;
for i =1:10
        ring_erode = imerode(ring,SE); 
        ring_next = bwareaopen(imfill(I_edge.*ring_erode,'holes'),50);
        ring_first=bitxor(ring,ring_next);
        hits=bitand(ring_first,shots);
        hits=rgb2gray(hits);
        [B,L] = bwboundaries(hits,"noholes");
        measurements = regionprops(L,"Circularity","Centroid");
        if isempty(measurements)
            circularities=0;
            centers=[0 0];
            else
            circularities=[measurements.Circularity];
            centers=vertcat(centers,measurements.Centroid);
            
           
        end
        
         for j=1:length(circularities)
            if circularities(j)>threshold
            results(i)=results(i)+1;
            position=[centers(j,:),radii];
            shots=insertShape(shots,"FilledCircle",position,Color=[0 0 0], Opacity=1, SmoothEdges=false);
            end
            
          
        end
  
        
        
        centers=[];
    
       
        ring=ring_next;
end





circularities=[];
ring = imfill(I_edge,'holes');
for i =1:5
        ring_erode = imerode(ring,SE); 
        ring_next = bwareaopen(imfill(I_edge.*ring_erode,'holes'),50);
        ring_next_next=imerode(ring_next,SE);



        ring_first=bitxor(ring,ring_next_next);
        hits=bitand(ring_first,shots);
        hits=rgb2gray(hits);
        [B,L] = bwboundaries(hits,"noholes");
        measurements = regionprops(L,"Circularity","Centroid");
        if isempty(measurements)
            circularities=0;
        else
            circularities=[measurements.Circularity];
        end
        for j=1:length(circularities)
        if circularities(j)>threshold
            results(i*2)=results(i*2)+1;
          
        end
    end

        ring=ring_next_next;
end