function [S, word_err] = ham_check(w)
%HAM_CHECK  RX error detection: syndrome of the received word(s).
%
%   w        : received word value(s), integers 0..32767
%   S        : syndrome value(s) 0..15   (binary S3 S2 S1 S0)
%   word_err : 1 if S ~= 0 (error detected), 0 if S == 0 (word valid)
%
%   S = (parity recomputed from the received data) XOR (received parity)

[~, H]   = ham_params();
w        = w(:);
r        = double(dec2bin(w, 15)) - '0';   % N x 15 bits, MSB first
s_bits   = mod(r * H.', 2);                % N x 4 = [S3 S2 S1 S0]
S        = bin2dec(char(s_bits + '0'));
word_err = double(S ~= 0);
end
