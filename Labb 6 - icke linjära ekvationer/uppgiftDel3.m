%Konstanter
p = 3;
c = 0.05;

%Plotta icke-linjära funktionen
fplot(@(x) k(x,p,c), [0 c]);

%Hitta nollställe vilket motsvarar andelen molekyler som sönderdelas (x)
sonderdelas = fzero(@(x) k(x, p, c), [0 c]);

disp(sonderdelas);