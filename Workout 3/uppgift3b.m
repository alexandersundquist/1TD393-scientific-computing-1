%Konstanter
R = 3;
c = 30;

%Hitta nollställe
h = fzero(@(h) vattenVolym(h,R,c), [0,4]);

disp(h);