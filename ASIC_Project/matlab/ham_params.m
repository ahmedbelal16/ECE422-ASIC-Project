function [G, H, Pm] = ham_params()
% Generator matrix G and parity-check matrix H of the Hamming(15,11) code
% Bit order (MSB first): data = [D10 ... D0], codeword = [data P3 P2 P1 P0]

eqs = { [0 1 2 4 6 7 10], ...   % P3
        [2 3 4 5 7 9 10], ...   % P2
        [1 2 3 4 6 8 9],  ...   % P1
        [0 1 2 3 5 7 8] };      % P0

Pm = zeros(11, 4);
for c = 1:4
    Pm(11 - eqs{c}, c) = 1;   % row 1 = D10, row 11 = D0
end

G = [eye(11) Pm];   % data first, parity last
H = gen2par(G);     % built-in function
end
