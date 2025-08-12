%{
Sai Jayanth Kalisi
EE 440
HW3 Q2

everything 4_3
%}

X = imread("4_3.jpeg");
Y = rgb2hsv(X);

[width, height, depth] = size(Y);

% a) Linear Stretch
% finding the scaling amount
maxH = max(max(Y(:,:,1)));
minH = min(min(Y(:,:,1)));
maxS = max(max(Y(:,:,2)));
minS = min(min(Y(:,:,2)));
maxV = max(max(Y(:,:,3)));
minV = min(min(Y(:,:,3)));
out_max = 1.0;
out_min = 0.0;

% Handling Linear Stretch
for i = 1:width
    for j = 1:height
        Y(i, j, 1) = (Y(i, j, 1) - minH) * (out_max - out_min) / (maxH - minH) + out_min;
        Y(i, j, 2) = (Y(i, j, 2) - minS) * (out_max - out_min) / (maxS - minS) + out_min;
        Y(i, j, 3) = (Y(i, j, 3) - minV) * (out_max - out_min) / (maxV - minV) + out_min;
    end
end

LinStretch = hsv2rgb(Y);

% Handling Histogram Equalization
frequencyList=zeros(256, 1);
probFreqList=zeros(256, 1);
probCumulative=zeros(256, 1);
cumulative=zeros(256, 1);
Corrected=zeros(256, 1);

sum = 0;
NumBins = 255;
binSize = 1.0/254.0;

% There is probably a better way to do this in the HSV realm. I've tried it
% below
% to the values themselves, we should be good here
s = 3;
Z = rgb2hsv(X);
for q = 1:width
   for r = 1:height
       Window = round(Z(q, r, s) / binSize);
       frequencyList(Window + 1, 1) = frequencyList(Window + 1, 1) + 1;
       probFreqList(Window + 1, 1) = probFreqList(Window + 1, 1) + 1;
   end
end
            
for t=1:256
   sum = sum+frequencyList(t, 1);
   cumulative(t, 1) = sum;
   probCumulative(t, 1) = cumulative(t,  1)/(width*height);
   Corrected(t, 1) = round(probCumulative(t, 1)*NumBins);
end
for u=1:width
    for v=1:height
       Z(u, v, s) = round(Corrected(round((NumBins * Z(u, v, s) / maxV) + 1)), 1);
    end
end

Z = uint8(hsv2rgb(Z));

% Handling Histogram Specification
Specked = rgb2hsv(X);
desired = zeros(256, 1);
desiredSize = size(desired);
for filler = 1:desiredSize
    desired(filler) = 0.9*tan(filler/256-0.5) + 0.5;
end

ActualSpecked = Specked;

for u=1:width
    for v=1:height
       ActualSpecked(u, v, 3) = desired(round(Specked(u, v, 3) * NumBins / maxV + 1));
    end
end

ActualSpecked = hsv2rgb(ActualSpecked);

% Plotting all 4_2 in one 4x3 plot
subplot(4, 3, 1)
imshow(X)
title("Original")

subplot(4, 3, 2)
imhist(X)
title("Original histogram")

subplot(4, 3, 3)
[counts, bins] = imhist(X);
total = max(cumsum(counts));
counts = counts/total;
plot(bins, cumsum(counts))
title("Original CDF")

subplot(4, 3, 4)
imshow(LinStretch)
title("Linear Stretched")

subplot(4, 3, 5)
imhist(LinStretch)
title("Linear histogram")

subplot(4, 3, 6)
[counts, bins] = imhist(LinStretch);
total = max(cumsum(counts));
counts = counts/total;
plot(bins, cumsum(counts))
title("Linear CDF")

subplot(4, 3, 7)
imshow(Z)
title("Histogram Equalization")

subplot(4, 3, 8)
imhist(Z)
title("Histogram Equalization Histogram")

subplot(4, 3, 9)
[counts, bins] = imhist(Z);
total = max(cumsum(counts));
counts = counts/total;
plot(bins, cumsum(counts))
title("Histogram Equalization CDF")

subplot(4, 3, 10)
imshow(ActualSpecked)
title("Histogram Specification")

subplot(4, 3, 11)
imhist(ActualSpecked)
title("Histogram Specification")

subplot(4, 3, 12)
[counts, bins] = imhist(ActualSpecked);
total = max(cumsum(counts));
counts = counts/total;
plot(bins, cumsum(counts))
title("Histogram Specification CDF")
