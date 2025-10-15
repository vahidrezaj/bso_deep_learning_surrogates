function [LF, HF] = x_decomposition(x, n)
x = extractdata(x);

% decomposition to LF and HF:
[LF, HF] = WaveLet_fun(x, n, "dmey");

LF = dlarray(LF,'SSCBT');
HF = dlarray(HF,'SSCBT');
end