function [x, t, time, lat, lon] = data_loader_function(target_vars, slp_data, bso_data)
% load dataset and preprocessing for inference mode
% target_vars is a vector of target index from 2 to 5:
%   (1. time) | 2. NorSva | 3. BSO-South | 4. BSO-North | 5. WSC flow
arguments 
    target_vars = 2:4
    slp_data = "data/slp_data"
    bso_data = "data/bso_flows"
end

% load data:
load(slp_data, "slp", "mean_slp", "std_slp", "lat", "lon")
load(bso_data, "bso_data")

% target variables:
t = double(bso_data{:,target_vars}) * 1e-6;
time = bso_data.time_centered;

% input variables:
slp = pagectranspose(slp);
slp = (slp - mean_slp) ./ std_slp; % normalize input
x = permute(slp, [1,2,4,3]);
x = dlarray(single(x),'SSCTB');