%% part1_main.m  -  Part I: MATLAB golden model of the Hamming(15,11) transceiver
%  Run this script and take screenshots of the Command Window and the figure
%  for your report.
clear; clc; close all;

[G, H, Pm] = ham_params();
fprintf('================ Hamming(15,11) golden model ================\n\n');
disp('Generator matrix G = [I11 | Pm]   (codeword = data * G mod 2):');
disp(G);
disp('Parity-check matrix H = [Pm'' | I4]   (syndrome = word * H'' mod 2):');
disp(H);

%% 1) Bit-ordering check (hint in the brief)
d0  = hex2dec('123');
msg = double(dec2bin(d0, 11)) - '0';
cw_default = encode(msg, 15, 11, 'hamming/binary');   % MATLAB's own Hamming code
cw_ours    = ham_encode(d0);                          % project code
fprintf('1) Bit-ordering check, data = 11''h123\n');
fprintf('   MATLAB default encode(..,''hamming''): %s  (0x%04X)\n', ...
        char(cw_default + '0'), bin2dec(char(cw_default + '0')));
fprintf('   Project code {data, P3 P2 P1 P0}    : %s  (0x%04X)\n', ...
        dec2bin(cw_ours, 15), cw_ours);
fprintf('   -> The default code gives a different word (its own parity\n');
fprintf('      equations / bit positions), so the project code is built from\n');
fprintf('      the brief''s equations as matrix G and used with encode().\n\n');

%% 2) Cross-check: built-in encode vs hand-written XOR, all 2048 data values
all_d  = (0:2047).';
cw_bi  = ham_encode(all_d);
cw_xor = ham_encode_xor(all_d);
fprintf('2) Cross-check built-in vs hand-written XOR : %d / 2048 match\n', ...
        sum(cw_bi == cw_xor));
[~, e_clean] = ham_check(cw_bi);
fprintf('   Clean codewords flagged as error          : %d (expect 0)\n\n', ...
        sum(e_clean));

%% 3) The doctor's test cases (packet level)
%  Each case = data sent by TX + the two words RX receives (header, payload).
lab = {'rx_valid', 'rx_error', '(ignored)'};
H   = hex2dec('7EBE');                 % correct header word
ex  = { 'Clean packet',            hex2dec('123'), H,              hex2dec('1234');
        '1-bit error in header',   hex2dec('123'), hex2dec('7CBE'), hex2dec('1234');
        '1-bit error in payload',  hex2dec('123'), H,              hex2dec('1235');
        '2-bit error in header',   hex2dec('123'), hex2dec('7EBD'), hex2dec('1234');
        '2-bit error in payload',  hex2dec('123'), H,              hex2dec('1035');
        'Payload = header (7EB)',  hex2dec('7EB'), H,              hex2dec('7EBE') };
fprintf('3) Doctor''s test cases - one example each\n');
fprintf('   %-24s %5s %8s | %6s %6s | %-9s %-9s %7s\n', ...
        'Case', 'data', 'TX sends', 'rx_hdr', 'rx_pay', 'header', 'payload', 'rx_data');
for n = 1:size(ex, 1)
    [d, rh, rp] = ex{n, 2:4};
    [cw, h, p, rx] = packet_model(d, rh, rp);
    if p == 2, rxs = '-'; else, rxs = dec2hex(rx, 3); end
    fprintf('   %-24s %5s %8s | %6s %6s | %-9s %-9s %7s\n', ex{n, 1}, ...
            dec2hex(d, 3), dec2hex(cw, 4), dec2hex(rh, 4), dec2hex(rp, 4), ...
            lab{h + 1}, lab{p + 1}, rxs);
end

[cases, group, names] = build_cases();
res = zeros(size(cases, 1), 2);
for n = 1:size(cases, 1)
    [~, res(n, 1), res(n, 2)] = packet_model(cases(n, 1), cases(n, 2), cases(n, 3));
end
fprintf('\n   Full test set (same packets as test_vectors.txt)\n');
fprintf('   %-30s %6s %10s %10s\n', 'Case', 'Lines', 'Hdr error', 'Pay error');
for g = 1:numel(names)
    idx = (group == g);
    fprintf('   %-30s %6d %10d %10d\n', names{g}, sum(idx), ...
            sum(res(idx, 1) == 1), sum(res(idx, 2) == 1));
end
fprintf('   Expected: errors are found only in the corrupted word, every time;\n');
fprintf('   the clean 7EB payloads give rx_valid (no false trigger).\n\n');

%% 4) Error statistics: random words with 0, 1, 2, 3 bit errors
rng(0);                                   % fixed seed -> same numbers every run
N = 10000;
rate = zeros(1, 4);
fprintf('4) Random error statistics (%d words per row)\n', N);
fprintf('   %-12s %10s %10s\n', 'Bit errors', 'Detected', 'Rate');
for ne = 0:3
    cw = ham_encode(randi([0 2047], N, 1));
    for n = 1:N
        if ne > 0
            pos   = randperm(15, ne) - 1;             % ne different bit positions
            cw(n) = bitxor(cw(n), sum(2.^pos));      % invert those bits (errors)
        end
    end
    [~, e] = ham_check(cw);
    rate(ne + 1) = 100 * mean(e);
    fprintf('   %-12d %10d %9.2f%%\n', ne, sum(e), rate(ne + 1));
end
fprintf('   Expected: 0%% / 100%% / 100%% / about 92%% (some 3-bit errors are missed)\n\n');

figure('Name', 'Error detection rate');
bar(0:3, rate);
xlabel('Number of bit errors per word');
ylabel('Detected (%)');
title('Hamming(15,11) error detection');
ylim([0 110]); grid on;
text(0:3, rate + 4, compose('%.1f%%', rate), 'HorizontalAlignment', 'center');

%% 5) Syndrome of every single-bit error (each bit of 15'h1234 inverted in turn)
base = hex2dec('1234');
fprintf('5) Single-bit error syndromes (sent codeword 15''h1234)\n');
fprintf('   %-5s %-5s %-9s %-7s\n', 'Bit', 'Name', 'Received', 'S3..S0');
for b = 14:-1:0
    if b >= 4, nm = sprintf('D%d', b - 4); else, nm = sprintf('P%d', b); end
    w = bitxor(base, 2^b);
    fprintf('   %-5d %-5s 0x%04X    %s\n', b, nm, w, dec2bin(ham_check(w), 4));
end
fprintf('   All 15 syndromes are different and non-zero -> every 1-bit error is detected.\n');
