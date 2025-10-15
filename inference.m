% Prediction BSO flows using DL-models and plot time series.
% There are nine trained models (initialized with different random seeds) that
% can be selected for flow prediction.
% for WSC flow, fine_tuned model should be selected with loading target index 5

clear
clc
close all
addpath functions

% load dataset:
[x, t, time] = data_loader_function(2:5);
flow_names = ["a. NorSva Flow"; "c. BSO-South Flow"; "b. BSO-North Flow"; "d. WSC Flow"];

% load model from 01 to 09 and predict:
y = flow_prediction_function("nets\mdl_01.mat", x);


% visualize the predicted flows:
figure
set(gcf, "InnerPosition", [715,310,700,750])
tiledlayout(4,3, TileSpacing="compact", Padding="compact");
for i = 1:4
    nexttile([1, 2])
    plot(time, t(:,i), Color=[1.00,0.41,0.16], DisplayName="reference flow", LineWidth=.7)
    hold on
    plot(time, y(:,i), Color=[0.30,0.75,0.93], DisplayName="predicted flow", LineWidth=.7)
    box on
    ylabel("flow (Sv)")
    title(flow_names(i), FontWeight="normal")
    if i ==1
        legend(NumColumns=2)
    end
    set(gca, FontSize=9, FontName= 'SansSerif')

    nexttile
    colormap("summer")
    dscatter(single(t(:,i)), y(:,i))
    hold on
    TRng = 1.2 * [min(t(:,i)), max(t(:,i))];
    plot(TRng, TRng, 'r', 'LineWidth', 1.5, 'HandleVisibility', 'off');
    xlim(TRng);
    ylim(TRng);
    box on
    grid on
    xlabel("reference flow (Sv)")
    ylabel("predict (Sv)")

    title(sprintf("R^2: %0.2f", ...
        1 - (sum( (t(:,i) - y(:,i)).^2) ./ sum( (t(:,i) - mean(t(:,i))).^2)) ), FontWeight="normal")
    set(gca, FontSize=9, FontName= 'SansSerif')
end