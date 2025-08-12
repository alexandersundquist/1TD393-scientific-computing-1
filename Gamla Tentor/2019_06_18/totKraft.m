function F = totKraft(H)

F = integral(@(z) kraft(z,H),0,H);

end