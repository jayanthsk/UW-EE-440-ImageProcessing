%{
Sai Jayanth Kalisi
EE 440
HW2 Q1 Part b2

enlarge by bilinear interpolation
%}

P = load('2_1.asc');
Q = P/256;
ScaleFactor = 4;

R = zeros(size(Q) * ScaleFactor);
[height, width] = size(Q);
for i = 1:width-1
    for j = 1:height-1
    % using the formula as seen in the class
        % slopes
        a = Q(j, i + 1) - Q(j, i);
        b = Q(j + 1, i) - Q(j, i);
        c = Q(j, i) - Q(j + 1, i) - Q(j, i+1) + Q(j+1, i+1);
        d = Q(j, i);

        % range/domains
        y = (ScaleFactor * i): (ScaleFactor * i + (ScaleFactor - 1));
        x = (ScaleFactor * j): (ScaleFactor * j + (ScaleFactor - 1));

        % summation and implementing slopes
        x4 = repmat(mod(x, ScaleFactor), ScaleFactor, 1);
        y4 = repmat(mod(y, ScaleFactor), ScaleFactor, 1)';
        cCalc = c * mod(y, ScaleFactor)' * mod(x, ScaleFactor);
        R(x, y) = (a * x4 + b * y4 + cCalc + d * ones(ScaleFactor, ScaleFactor));
    end
end

imshow(R)
