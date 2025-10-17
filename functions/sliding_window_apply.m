function [results, time_out] = sliding_window_apply(data, L, Stride, kernel, time)
% Applies a custom function `kernel` to sliding windows of data.

arguments
    data {mustBeNonempty} = []  % input time series (vector)
    L = 365*24                  % window length
    Stride = 365*24             % how the kernel moves with overlaps across the input data
    kernel {mustBeNonempty} = [] % function handle to apply on each window
    time = []                   % coresponding time vector
end

n = length(data);
num_windows = floor((n - L)/Stride) + 1;

for i = 1:num_windows
    start_idx = (i-1)*Stride + 1;
    window = data(start_idx : start_idx + L - 1);
    results(i,:) = kernel(window); %#ok
    
    if ~isempty(time)
        time_out(i,1) = time(start_idx + floor(L/2)); %#ok
    end
end