function [F] = friktionsfaktor(Re,f)

F = 4*log10(Re*sqrt(f))-0.4 -1/sqrt(f);