function [exp_cw, exp_hdr, exp_pay, exp_rx] = packet_model(data, hdr_flip, pay_flip)
%PACKET_MODEL  One packet:  TX  ->  noisy link  ->  RX.
%
%   Inputs
%     data     : payload data, 0..2047
%     hdr_flip : bits to flip in the header word  (XOR mask, 0 = no error)
%     pay_flip : bits to flip in the payload word (XOR mask, 0 = no error)
%
%   Outputs (the "expected" values written to test_vectors.txt)
%     exp_cw  : payload codeword TX must send (before any flip)
%     exp_hdr : 0 = header OK    -> rx_valid
%               1 = header error -> rx_error
%     exp_pay : 0 = payload OK    -> rx_valid
%               1 = payload error -> rx_error
%               2 = not checked (header was bad, RX ignores this packet)
%     exp_rx  : expected rx_data = data field [14:4] of the received payload
%               (0 when not checked)
%
%   RX rules agreed for this project:
%     - a good header is exactly {11'h7EB, P(7EB)} = 15'h7EBE
%     - while searching, a non-zero word with a non-zero syndrome = bad header
%     - after a bad header, RX does NOT take the data and keeps searching

HDR_CW = ham_encode(hex2dec('7EB'));      % header codeword = 15'h7EBE
exp_cw = ham_encode(data);                % payload codeword

rx_hdr = bitxor(HDR_CW, hdr_flip);        % header as RX receives it
rx_pay = bitxor(exp_cw, pay_flip);        % payload as RX receives it
[~, hdr_err] = ham_check(rx_hdr);

if rx_hdr == HDR_CW                       % ---- good header ----
    exp_hdr = 0;
    [~, pay_err] = ham_check(rx_pay);
    exp_pay = pay_err;
    exp_rx  = floor(rx_pay / 16);         % received data field [14:4]

elseif hdr_err                            % ---- bad header ----
    exp_hdr = 1;
    exp_pay = 2;                          % RX ignores the payload
    exp_rx  = 0;
    if pay_flip ~= 0 || rx_pay == HDR_CW
        error('packet_model: bad header + corrupted or 7EB payload is not a supported test case');
    end

else
    error('packet_model: hdr_flip turned the header into another valid word (needs >= 3 bits)');
end
end
