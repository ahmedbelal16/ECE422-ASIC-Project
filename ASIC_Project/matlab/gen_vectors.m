%% gen_vectors.m  -  writes test_vectors.txt for the Verilog testbench   (BONUS)
%
%  One line per packet, 7 hex fields separated by spaces:
%     data  exp_codeword  rx_hdr  rx_pay  exp_hdr  exp_pay  exp_rx_data
%     |---- TX test ---|  |-------------- RX test ------------------|
%  (see README.txt for the meaning of each field)
clear; clc;

[cases, group, names] = build_cases();
fid = fopen('test_vectors.txt', 'w');
for n = 1:size(cases, 1)
    d = cases(n, 1); rh = cases(n, 2); rp = cases(n, 3);
    [cw, h, p, rx] = packet_model(d, rh, rp);
    fprintf(fid, '%03X %04X %04X %04X %d %d %03X\n', d, cw, rh, rp, h, p, rx);
end
fclose(fid);

fprintf('test_vectors.txt written: %d lines\n', size(cases, 1));
for g = 1:numel(names)
    idx = find(group == g);
    fprintf('   lines %4d - %4d : %s\n', idx(1), idx(end), names{g});
end
