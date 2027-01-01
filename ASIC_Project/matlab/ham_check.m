function [S, word_err] = ham_check(w)
% RX error detection: calculates the syndrome of the received word
% w = received word, S = syndrome, word_err = 1 if an error is detected

[~, H]   = ham_params();
w        = w(:);
r        = double(dec2bin(w, 15)) - '0';   % integers to bits
s_bits   = mod(r * H.', 2);                % syndrome bits [S3 S2 S1 S0]
S        = bin2dec(char(s_bits + '0'));    % bits to integers
word_err = double(S ~= 0);                 % S = 0 means no error
end
