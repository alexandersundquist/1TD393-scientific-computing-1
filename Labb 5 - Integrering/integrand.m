%Funkar inte:p
function [integ] = integrand (r, r0)


integ = 2*((1-(r/r0)).^(1/6)) * 2*pi.*r;