function cw = ham_encode(d)
%HAM_ENCODE  TX parity generation, using MATLAB's built-in encode()
%            with the project's generator matrix G.
%
%   d  : data value(s), integers 0..2047 (scalar or vector)
%   cw : codeword value(s), integers 0..32767 = {d, P3 P2 P1 P0}
%
%   Example: ham_encode(hex2dec('123'))  ->  hex 1234

G    = ham_params();
d    = d(:);
msg  = double(dec2bin(d, 11)) - '0';              % N x 11 bits, MSB first
bits = encode(msg, 15, 11, 'linear/binary', G);   % N x 15 bits
cw   = bin2dec(char(bits + '0'));                 % back to integers
end
