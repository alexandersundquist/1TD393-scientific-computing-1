function s = fallHastighetIntegral(a,T,g,m,c)

s = integral (@(t) fallHastighet(t,g,m,c), a, T);

end