function [cases, group, names] = build_cases()
%BUILD_CASES  The list of test packets, one row each: [data, hdr_flip, pay_flip]
%   group(n) says which case row n belongs to (index into names).

names = {'Clean packet (all 2048 data)', ...
         '1-bit error in header', ...
         '1-bit error in payload', ...
         '2-bit error in header', ...
         '2-bit error in payload', ...
         'Payload = header (7EB)'};
cases = zeros(0, 3);
group = zeros(0, 1);
k = 0;                                   % counter for pick_data

% 1) clean packets: every possible data value
for d = 0:2047
    cases(end+1, :) = [d 0 0];               group(end+1, 1) = 1; %#ok<AGROW>
end
% 2) 1-bit error in header: every bit position 0..14
for i = 0:14
    k = k + 1;
    cases(end+1, :) = [pick_data(k) 2^i 0];  group(end+1, 1) = 2; %#ok<AGROW>
end
% 3) 1-bit error in payload: every bit position 0..14
for i = 0:14
    k = k + 1;
    cases(end+1, :) = [pick_data(k) 0 2^i];  group(end+1, 1) = 3; %#ok<AGROW>
end
% 4) 2-bit error in header: all 105 bit pairs
for i = 0:13
    for j = i+1:14
        k = k + 1;
        cases(end+1, :) = [pick_data(k) 2^i+2^j 0]; group(end+1, 1) = 4; %#ok<AGROW>
    end
end
% 5) 2-bit error in payload: all 105 bit pairs
for i = 0:13
    for j = i+1:14
        k = k + 1;
        cases(end+1, :) = [pick_data(k) 0 2^i+2^j]; group(end+1, 1) = 5; %#ok<AGROW>
    end
end
% 6) payload = header pattern 7EB: clean (5x) and every 1-bit payload error
HDR = hex2dec('7EB');
for t = 1:5
    cases(end+1, :) = [HDR 0 0];             group(end+1, 1) = 6; %#ok<AGROW>
end
for i = 0:14
    cases(end+1, :) = [HDR 0 2^i];           group(end+1, 1) = 6; %#ok<AGROW>
end
end
