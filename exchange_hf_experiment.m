% Script for running sensivity experiment of the Barents Sea Opening flows
% The experiment determins the mean flows by exchanging high-frequncy
% componments between two extended intervals at decomposition level of n.
%
% Refer to Figure 3 of the reference 
% Reference: Hordoir et al., (2025). Barents Sea Atlantification Driven by a Shift in Atmospheric Synoptic Timescale

clear 
clc
close all
addpath functions

% model:
mdl_dir = "nets\mdl_01.mat";
% level of decomposition:
n = 8;


% load dataset and model:
[x, t, time] = data_loader_function(2:5);

% decomposition to low and high-frequency components
[LF, HF] = x_decomposition(x, n);

y = flow_prediction_function(mdl_dir, x);

% select intervals for exchange HF:
d1 = [datetime(1980,1,2), datetime(2001,1,1)];
d2 = [datetime(2001,1,1), datetime(2022,1,1)];
I1 = time >= d1(1) & time < d1(2); 
I2 = time >= d2(1) & time < d2(2); 
fprintf(' intervals: \n\t I1: from %s to %s (%0.2f years) \n\t I2: from %s to %s (%0.2f years)\n\n', ...
    string(d1(1)), string(d1(2)), sum(I1)/365.25/24, ...
    string(d2(1)), string(d2(2)), sum(I2)/365.25/24)

% predict baslines (n=0):
y_b = flow_prediction_function(mdl_dir, x);
% overall modelling bias (to harmonize all nine models):
B = mean(y_b - t);
y_b = y_b - B; % removing mean difference from prediction don't change the trend
% mean flow of the baseline for two intervals:
yb_I1 = mean(y_b(I1,:));
yb_I2 = mean(y_b(I2,:));

fprintf(' Results of %s: \n', mdl_dir)
fprintf(' For n = 0, mean flows of [NorSva Flow, BSO-South Flow, BSO-North Flow, WSC Flow] are:\n')
fprintf(' \t I1:\t %s \t (Sv)\n', num2str(yb_I1,'%0.2f,\t'))
fprintf(' \t I2:\t %s \t (Sv)\n', num2str(yb_I2,'%0.2f,\t'))


% predict mean flow for two intervals, when the HF component was exchanged:
%   - removing mean difference from prediction don't change the trend
y_ex_I1 = flow_prediction_function(mdl_dir, LF(:,:,:,:, I1) + HF(:,:,:,:, I2)) - B;
y_ex_I1 = mean(y_ex_I1); 
y_ex_I2 = flow_prediction_function(mdl_dir, LF(:,:,:,:, I2) + HF(:,:,:,:, I1)) - B;
y_ex_I2 = mean(y_ex_I2); 

fprintf(' For n = %i, mean flows:\n', n)
fprintf(' \t I1:\t %s \t (Sv)\n', num2str(y_ex_I1,'%0.2f,\t'))
fprintf(' \t I2:\t %s \t (Sv)\n', num2str(y_ex_I2,'%0.2f,\t'))
