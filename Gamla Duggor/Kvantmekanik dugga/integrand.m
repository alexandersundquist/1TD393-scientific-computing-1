function out = integrand(x,k,sigma)

out = sin(k*x).*exp(-(x.^2/(2*sigma^2)));

end