function vt = fallHastighet(t,g,m,c)

vt = g*m/c*(1-exp(-c*t/m));

end
