function d = pick_data(k)
% Data for test number k. It looks random but is fixed, so every run is the same

d = mod(97*k + 31, 2048);
if d == hex2dec('7EB')   % 7EB is kept for the "payload = header" case
    d = d + 1;
end
end
