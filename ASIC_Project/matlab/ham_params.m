function [G, H, Pm] = ham_params()
%HAM_PARAMS  Matrices of the project's Hamming(15,11) code.
%
%   Bit order (same as the Verilog, MSB first):
%     data     = [D10 D9 ... D0]                (11 bits)
%     codeword = [D10 ... D0  P3 P2 P1 P0]      (15 bits) = Codeword[14:0]
%
%   Parity equations (from the project brief):
%     P3 = D0^D1^D2^D4^D6^D7^D10
%     P2 = D2^D3^D4^D5^D7^D9^D10
%     P1 = D1^D2^D3^D4^D6^D8^D9
%     P0 = D0^D1^D2^D3^D5^D7^D8
%
%   G  : 11x15 generator matrix   -> codeword = data * G  (mod 2)
%   H  :  4x15 parity-check matrix -> syndrome = word * H' (mod 2)
%   Pm : 11x4 parity part of G

eqs = { [0 1 2 4 6 7 10], ...   % data bits in P3
        [2 3 4 5 7 9 10], ...   % data bits in P2
        [1 2 3 4 6 8 9],  ...   % data bits in P1
        [0 1 2 3 5 7 8] };      % data bits in P0

Pm = zeros(11, 4);
for c = 1:4
    Pm(11 - eqs{c}, c) = 1;     % data bit D(b) sits in row 11-b (row 1 = D10)
end

G = [eye(11) Pm];               % systematic: data first, parity last
H = gen2par(G);                 % built-in: converts [I Pm] into [Pm' I4]
end
