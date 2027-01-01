function cw = ham_encode_xor(d)
% Same job as ham_encode, but written by hand from the parity equations
% Used only to check that ham_encode is correct

cw = zeros(numel(d), 1);
for n = 1:numel(d)
    D  = bitget(d(n), 1:11);               % D(1) = D0 ... D(11) = D10
    x  = @(idx) mod(sum(D(idx + 1)), 2);   % XOR of the listed bits
    P3 = x([0 1 2 4 6 7 10]);
    P2 = x([2 3 4 5 7 9 10]);
    P1 = x([1 2 3 4 6 8 9]);
    P0 = x([0 1 2 3 5 7 8]);
    cw(n) = d(n)*16 + P3*8 + P2*4 + P1*2 + P0;
end
end
