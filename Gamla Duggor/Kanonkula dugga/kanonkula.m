function out = kanonkula(t,theta,m,g,k,v0)

out = (m/k*v0*sin(theta)+m^2/k^2*g)*(1-exp(-k/m*t))-m/k*g*t;

end 