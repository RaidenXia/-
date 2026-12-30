A = zeros(1,6,10);
for i = 1:10
    A(1,:,i) = [1 2 3 4 5 6] * i;
end
disp(A);
