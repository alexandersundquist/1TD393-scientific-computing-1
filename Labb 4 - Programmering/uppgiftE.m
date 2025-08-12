x = input("Ge ett tal: ");
y = input("Ge ett tal: ");

if x+y > 0
    w = sqrt(x+y);
    disp(w);
elseif x+y == 0
    w = 0;
    disp(w);
else
    disp("Talet är imaginärt");
end
