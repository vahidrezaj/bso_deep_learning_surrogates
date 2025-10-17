function [Tm, psd, f] = psd_params_computation(data, f_lim, fs)
% input data is a vector of variable
% other parameters:
%   fs: sampling frequency, default is 24 for hourly input data and computing
%       the spectral mean period (Tm), with units in days
%   f_lim: range of frequency [f_min, f_max] in compatible units of fs,
%       default is [24/2^9 1] '1/day', which is the range identified in
%       Jahanmard et al. 2025
%
% Tm: spectral mean period of range f_lim
% psd and f are vector of power spectrum and frequncy, respectively
arguments
    data 
    f_lim = [24/2^9 1]
    fs = 24
end

n = length(data);

% Window function: reference "Generation and Analysis of Random Waves" - Taper data window
tap1 = 0.5 * (1-cos(10*pi*(0:floor((n-1)/10+.001))/(n-1)));
tap2 = 1.004 * ones(1,length(ceil((n-1)/10+.001):floor(9*(n-1)/10+.001)));
tap3 = 0.5 * (1+cos(10*pi*(0:floor((n-1)/10-.001))/(n-1)));
win_func = [tap1,tap2,tap3]';

% power spectral density (PSD)
data = data - mean(data);
[psd,f] = periodogram(data, win_func, [], fs);

% tirm by frequency range:
psd = psd(f > f_lim(1) & f < f_lim(2),:);
f =   f  (f > f_lim(1) & f < f_lim(2));

% compute spectral params:
m0 = trapz(f, psd);
m1 = trapz(f, f.*psd);
Tm = m0 / m1;
