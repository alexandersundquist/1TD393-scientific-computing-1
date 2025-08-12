Fmax = 750;
startgissning = 18;
Hmax = fzero(@(H) totKraft(H) - Fmax, startgissning);
disp(Hmax);