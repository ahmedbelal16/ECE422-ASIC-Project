function [exp_cw, exp_hdr, exp_pay, exp_rx] = packet_model(data, rx_hdr, rx_pay)
% Golden model of one packet: the outputs expected from TX and RX
% data = data sent by TX, rx_hdr and rx_pay = the two words received by RX
% exp_cw  : payload codeword that TX must send
% exp_hdr : 0 = header OK, 1 = header error
% exp_pay : 0 = payload OK, 1 = payload error, 2 = not checked
% exp_rx  : data that RX must give (0 if not checked)

HDR_CW = ham_encode(hex2dec('7EB'));   % correct header = 15'h7EBE
exp_cw = ham_encode(data);             % codeword of the data
[~, hdr_err] = ham_check(rx_hdr);      % check the header

if rx_hdr == HDR_CW   % good header: check the payload
    exp_hdr = 0;
    [~, pay_err] = ham_check(rx_pay);
    exp_pay = pay_err;
    exp_rx  = floor(rx_pay / 16);   % data bits [14:4]

elseif hdr_err   % bad header: ignore the payload
    exp_hdr = 1;
    exp_pay = 2;
    exp_rx  = 0;
    if rx_pay ~= exp_cw || rx_pay == HDR_CW
        error('packet_model: bad header + corrupted or 7EB payload is not a supported test case');
    end

else
    error('packet_model: received header is another valid word (needs >= 3 errors)');
end
end
