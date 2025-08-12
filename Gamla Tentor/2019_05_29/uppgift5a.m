startgissning = 1.3;
answer = fzero(@(x) ekv(x), startgissning);
disp(answer);