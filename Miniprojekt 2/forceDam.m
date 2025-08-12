function [F] = forceDam (p,g,pol,y)

yVek = [y^1, y^2, y^3, y^4, y^5, y^6]; 

F = p*g*(20-y).*(y.*pol);