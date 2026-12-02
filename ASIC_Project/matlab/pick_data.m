function d = pick_data(k)
%PICK_DATA  Data value for test number k (looks random, but is fixed, so
%           test_vectors.txt is identical every time you run gen_vectors).
d = mod(97*k + 31, 2048);
if d == hex2dec('7EB')        % 7EB is kept for the "payload = header" case
    d = d + 1;
end
end
