function y = flow_prediction_function(mdl_dir, x)
% Using this function to avoid out of memory error
arguments
    mdl_dir = "nets\mdl_01"
    x {mustBeNonempty} = []
end
% load model from 01 to 09 and predict:
load(mdl_dir, "dlnet")
y = permute(extractdata(dlnet.predict(x)), [3,1,2]);
clear dlnet

load(mdl_dir, "dlnet_fineTuned_WSC")
y(:,4) = permute(extractdata(dlnet_fineTuned_WSC.predict(x)), [3,1,2]);
