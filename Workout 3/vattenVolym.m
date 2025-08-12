function [V] = vattenVolym (h,R,c)

V = pi*h^2*(3*R-h)/3 - c;