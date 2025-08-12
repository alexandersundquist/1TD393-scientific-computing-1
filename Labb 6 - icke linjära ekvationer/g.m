function gr = g(r, r0, c)
 % gr = g(r, r0, c)
 % Beräknar funktionen g(r) = 2(1-r/r0)^(1/6) - c
 gr = 2*(1-r/r0).^(1/6) - c;