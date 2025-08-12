%Funktion som beskriver hastigheten vid frittfall utifrån 4 parametrar
%Alexander Sundquist

function [v] = speedSkydive (g,m,c,t)

v = (g*m/c)*(1-exp(-c*t/m));

