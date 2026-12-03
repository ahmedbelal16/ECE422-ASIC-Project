function [exp_cw, exp_hdr, exp_pay, exp_rx] = packet_model(data, rx_hdr, rx_pay)
%PACKET_MODEL  Golden model of one packet.
%
%   Inputs
%     data   : payload data given to TX, 0..2047
%     rx_hdr : header word received by RX
%     rx_pay : payload word received by RX
%
%   Outputs (the "expected" values written to test_vectors.txt)
%     exp_cw  : payload codeword TX must send = {data, P3 P2 P1 P0}
%     exp_hdr : 0 = header OK    -> rx_valid
%               1 = header error -> rx_error
%     exp_pay : 0 = payload OK    -> rx_valid
%               1 = payload error -> rx_error
%               2 = not checked (header was bad, RX ignores this packet)
%     exp_rx  : expected rx_data = data field [14:4] of the received payload
%               (0 when not checked)
%
%   RX rules used in this project:
%     - a good header is exactly {11'h7EB, P(7EB)} = 15'h7EBE
%     - while searching, a non-zero word with a non-zero syndrome = bad header
%     - after a bad header, RX does NOT take the data and keeps searching

HDR_CW = ham_encode(hex2dec('7EB'));      % header codeword = 15'h7EBE
exp_cw = ham_encode(data);                % payload codeword TX sends
[~, hdr_err] = ham_check(rx_hdr);         % syndrome check of the header

if rx_hdr == HDR_CW                       % ---- good header ----
    exp_hdr = 0;
    [~, pay_err] = ham_check(rx_pay);     % syndrome check of the payload
    exp_pay = pay_err;
    exp_rx  = floor(rx_pay / 16);         % received data field [14:4]

elseif hdr_err                            % ---- bad header ----
    exp_hdr = 1;
    exp_pay = 2;                          % RX ignores the payload
    exp_rx  = 0;
    if rx_pay ~= exp_cw || rx_pay == HDR_CW
        error('packet_model: bad header + corrupted or 7EB payload is not a supported test case');
    end

else
    error('packet_model: received header is another valid word (needs >= 3 errors)');
end
end
