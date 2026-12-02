%% gen_vectors.m  -  writes test_vectors.txt for the Verilog testbench
%
%  One line per packet, 7 hex fields separated by spaces:
%     data  hdr_flip  pay_flip  exp_codeword  exp_hdr  exp_pay  exp_rx_data
%     (see README.txt for the meaning of each field)
clear; clc;

[cases, group, names] = build_cases();
fid = fopen('test_vectors.txt', 'w');
for n = 1:size(cases, 1)
    [cw, h, p, rx] = packet_model(cases(n, 1), cases(n, 2), cases(n, 3));
    fprintf(fid, '%03X %04X %04X %04X %d %d %03X\n', ...
            cases(n, 1), cases(n, 2), cases(n, 3), cw, h, p, rx);
end
fclose(fid);

fprintf('test_vectors.txt written: %d lines\n', size(cases, 1));
for g = 1:numel(names)
    idx = find(group == g);
    fprintf('   lines %4d - %4d : %s\n', idx(1), idx(end), names{g});
end
