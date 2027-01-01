function [cases, group, names] = build_cases()
% List of all the test packets, one row each: [data, rx_hdr, rx_pay]
% rx_hdr and rx_pay are the two words received by RX, with or without errors
% group(n) is the test case of row n
% An error is made by inverting a bit: bitxor(word, 2^i) inverts bit i

names = {'Clean packet (all 2048 data)', ...
         '1-bit error in header', ...
         '1-bit error in payload', ...
         '2-bit error in header', ...
         '2-bit error in payload', ...
         'Payload = header (7EB)'};
HDR    = hex2dec('7EB');
HDR_CW = ham_encode(HDR);   % correct header = 15'h7EBE
cases  = zeros(0, 3);
group  = zeros(0, 1);
k = 0;

% 1) Clean packets: all 2048 data values
for d = 0:2047
    cases(end+1, :) = [d HDR_CW ham_encode(d)];                         group(end+1, 1) = 1;
end
% 2) 1-bit error in the header: each of the 15 bits
for i = 0:14
    k = k + 1; d = pick_data(k);
    cases(end+1, :) = [d bitxor(HDR_CW, 2^i) ham_encode(d)];            group(end+1, 1) = 2;
end
% 3) 1-bit error in the payload: each of the 15 bits
for i = 0:14
    k = k + 1; d = pick_data(k);
    cases(end+1, :) = [d HDR_CW bitxor(ham_encode(d), 2^i)];            group(end+1, 1) = 3;
end
% 4) 2-bit error in the header: all 105 pairs of bits
for i = 0:13
    for j = i+1:14
        k = k + 1; d = pick_data(k);
        cases(end+1, :) = [d bitxor(HDR_CW, 2^i + 2^j) ham_encode(d)];  group(end+1, 1) = 4;
    end
end
% 5) 2-bit error in the payload: all 105 pairs of bits
for i = 0:13
    for j = i+1:14
        k = k + 1; d = pick_data(k);
        cases(end+1, :) = [d HDR_CW bitxor(ham_encode(d), 2^i + 2^j)];  group(end+1, 1) = 5;
    end
end
% 6) Payload = header (7EB): 5 clean packets, then each 1-bit error
for t = 1:5
    cases(end+1, :) = [HDR HDR_CW HDR_CW];                              group(end+1, 1) = 6;
end
for i = 0:14
    cases(end+1, :) = [HDR HDR_CW bitxor(HDR_CW, 2^i)];                 group(end+1, 1) = 6;
end
end
