limit = input("Ge övre gräns Fibonaccital: ");
fib = [1;1];
i = 3;
f = fib(i-1)+fib(i-2);
while f<=limit
    fib = [fib; f];
    i = i+1;
    f=fib(i-1)+fib(i-2);
end
disp(fib)