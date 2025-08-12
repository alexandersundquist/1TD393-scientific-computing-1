%Givna mätvärden för gamla modellen
v = 10:10:120;
C = [170 162 177 189 182 212 194 231 221 251 266 283];

%Måste anpassa ett polynom till mätvärdena för gamla modellen och väljer
%ett andragradspolynom, då trenden på mätvärdena efterliknar den formen
gradtal = 2;

%Parametrar till nya modellen
C0 = 100;
a = 0.01;

%Vill hitta skärningspunkten mellan gamla modellens polynom och nya
%modellens polynom. newModel = oldModel --> newModel-oldModel = 0. 
%För att göra det använder vi fzero. 
init_guess = 80;
intersect = fzero(@(x) newModelEnergyConsumption(x,C0,a)-oldModelEnergyConsumption(x,v,C,gradtal), init_guess);

disp(['Nya modellen kommer konsumera mindre energi än den gamla upptill en ungefärlig hastighet av: ', num2str(intersect), ' km/h']);