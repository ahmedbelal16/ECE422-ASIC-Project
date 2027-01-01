function cw = ham_encode(d)
% TX parity generation, using MATLAB's built-in encode()
% d = data (0 to 2047), cw = codeword {d, P3 P2 P1 P0}

G    = ham_params();
d    = d(:);
msg  = double(dec2bin(d, 11)) - '0';              % integers to bits
bits = encode(msg, 15, 11, 'linear/binary', G);   % add the 4 parity bits
cw   = bin2dec(char(bits + '0'));                 % bits to integers
end
