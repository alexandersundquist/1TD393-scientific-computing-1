function [c] = hypotenusa (a, b)

if a < 0 || b < 0
    disp("Kateten får inte vara negativ");
else
    c=sqrt(a^2 + b^2);
end
