%{
Sai Jayanth Kalisi
EE 440
HW2 Q1 Part b1

enlarge by repeating
%}

P = load('2_1.asc');
Q = P/256;
ScaleFactor = 4;

R = zeros(size(Q) * ScaleFactor);
[width, height] = size(Q)
for i = 1:height
    for j = 1:width
        R(4*j:4*j+3, 4*i:4*i+3) = Q(j, i);
    end
end

imshow(R)
