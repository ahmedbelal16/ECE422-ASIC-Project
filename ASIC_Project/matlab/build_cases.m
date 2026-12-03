function [cases, group, names] = build_cases()
%BUILD_CASES  The list of test packets, one row each:
%               [data, rx_hdr, rx_pay]
%   data   : payload data sent by TX
%   rx_hdr : header word as RECEIVED by RX  (15'h7EBE if no error)
%   rx_pay : payload word as RECEIVED by RX (correct codeword if no error)
%   group(n) says which test case row n belongs to (index into names).
%
%   Error words are made by inverting bit(s) of the correct codeword:
%   bitxor(word, 2^i) inverts bit i.

names = {'Clean packet (all 2048 data)', ...
         '1-bit error in header', ...
         '1-bit error in payload', ...
         '2-bit error in header', ...
         '2-bit error in payload', ...
         'Payload = header (7EB)'};
HDR    = hex2dec('7EB');
HDR_CW = ham_encode(HDR);                % correct header word 15'h7EBE
cases  = zeros(0, 3);
group  = zeros(0, 1);
k = 0;                                   % counter for pick_data

% 1) clean packets: every possible data value
for d = 0:2047
    cases(end+1, :) = [d HDR_CW ham_encode(d)];                         group(end+1, 1) = 1; %#ok<AGROW>
end
% 2) 1-bit error in header: bit i of the header inverted, i = 0..14
for i = 0:14
    k = k + 1; d = pick_data(k);
    cases(end+1, :) = [d bitxor(HDR_CW, 2^i) ham_encode(d)];            group(end+1, 1) = 2; %#ok<AGROW>
end
% 3) 1-bit error in payload: bit i of the payload inverted, i = 0..14
for i = 0:14
    k = k + 1; d = pick_data(k);
    cases(end+1, :) = [d HDR_CW bitxor(ham_encode(d), 2^i)];            group(end+1, 1) = 3; %#ok<AGROW>
end
% 4) 2-bit error in header: bits i and j inverted, all 105 pairs
for i = 0:13
    for j = i+1:14
        k = k + 1; d = pick_data(k);
        cases(end+1, :) = [d bitxor(HDR_CW, 2^i + 2^j) ham_encode(d)];  group(end+1, 1) = 4; %#ok<AGROW>
    end
end
% 5) 2-bit error in payload: bits i and j inverted, all 105 pairs
for i = 0:13
    for j = i+1:14
        k = k + 1; d = pick_data(k);
        cases(end+1, :) = [d HDR_CW bitxor(ham_encode(d), 2^i + 2^j)];  group(end+1, 1) = 5; %#ok<AGROW>
    end
end
% 6) payload = header pattern 7EB: clean (5x) and every 1-bit payload error
for t = 1:5
    cases(end+1, :) = [HDR HDR_CW HDR_CW];                              group(end+1, 1) = 6; %#ok<AGROW>
end
for i = 0:14
    cases(end+1, :) = [HDR HDR_CW bitxor(HDR_CW, 2^i)];                 group(end+1, 1) = 6; %#ok<AGROW>
end
end
