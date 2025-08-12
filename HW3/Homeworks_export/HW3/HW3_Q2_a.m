%{
Sai Jayanth Kalisi
EE 440
HW3 Q2 A

RGB
%}

IMG = imread("3_2.bmp", "bmp");
IMGR = uint8(zeros(size(IMG)));
IMGR(:, :, 1) = IMG(:, :, 1);

IMGG = uint8(zeros(size(IMG)));
IMGG(:, :, 2) = IMG(:, :, 2);

IMGB = uint8(zeros(size(IMG)));
IMGB(:, :, 3) = IMG(:, :, 3);

subplot(2, 2, 1)
imshow(IMGR)
title('Red')

subplot(2, 2, 2)
imshow(IMGG)
title('Green')

subplot(2, 2, 3)
imshow(IMGB)
title('Blue')

IMGtotal = uint8(zeros(size(IMG)));
IMGtotal(:,:,1) = IMG(:,:,1);
IMGtotal(:,:,2) = IMG(:,:,2);
IMGtotal(:,:,3) = IMG(:,:,3);

subplot(2, 2, 4)
imshow(IMGtotal)
title('Original')