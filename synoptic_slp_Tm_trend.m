% Computing spectral mean period of the sea level pressure (SLP)
clear
clc
close all
addpath functions

% load SLP data:
load ("data\slp_data.mat", "slp", "lat", "lon", "time")


% Compute the spectral mean period (Tm) at each grid point:
len = 365*24;             % annual cmputation
stride = 365*24;        % without overlapping
fs = 24;  % sampliing freq.
f_lim = [24/2^9 1]; % frequency range
kernel = @(x) psd_params_computation(x, f_lim, fs);

Tm = nan([size(slp, 1:2), floor((size(slp, 3) - len)/stride) + 1]);
m0 = Tm;
Tm_trd = nan(size(slp, 1:2));
Tm_p_value = Tm_trd;

for i = 1: size(slp, 1)
    for j = 1:size(slp, 2)
        [results, win_time] = sliding_window_apply(squeeze(slp(i,j,:)), ...
                                                   len, stride, ...
                                                   kernel, ...
                                                   time);
        Tm(i,j,:) = results; % (day)
        
        % trend: (day/year)
        [Tm_trd(i,j), Tm_p_value(i,j)] = linear_trend_cal(results, win_time);

    end
end

%% visualization:
figure
set(gcf, "InnerPosition", [35.4,106.6,1484,592])
tiledlayout(1, 3, TileSpacing= "compact", Padding="compact")

ax = nexttile;
contour_plot(Tm_trd*24, ax, 1, lat, lon, Tm_p_value)
title("a. Linear trend of {\itT_m} (1980-2021)", FontWeight="normal")
c = colorbar;
c.Label.String = "hours/year";
c.Location = "southoutside";
c.FontSize = 14;
set(gca, "FontSize", 14, "FontName", 'Sans Serif')
clim([-.1 .45])

ax1 = nexttile;
contour_plot(mean(Tm(:,:,win_time < datetime(2000,7,1)),3), ax1, 2, lat, lon)
clim([5.8, 6.8])
title("b. Average {\itT_m} from 1980 to 2000", FontWeight="normal")
set(gca, "FontSize", 14, "FontName", 'Sans Serif')

ax1 = nexttile;
contour_plot(mean(Tm(:,:,win_time > datetime(2000,7,1)),3), ax1, 2, lat, lon)
clim([5.8, 6.8])
title("b. Average {\itT_m} from 2001 to 2021", FontWeight="normal")
c = colorbar;
c.Label.String = "days";
c.FontSize = 14;
c.Location = "southoutside";
c.Position([1,3]) = [0.363, 0.585];
set(gca, "FontSize", 14, "FontName", 'Sans Serif')


%% Time series of Tm
point = [62.5 -5]; % (lat, lon)

i = find(lon(:,1) == point(2));
j = find(lat(1,:) == point(1));

figure
set(gcf, "InnerPosition", [305,269.8,940.8,240.8])
plot(win_time, squeeze(Tm(i,j,:)), LineWidth=1, Color=[0.30,0.75,0.93])
hold on
[trd_val, p_value, trd] = linear_trend_cal(squeeze(Tm(i,j,:)), win_time);
plot(win_time, trd, '--',LineWidth=2, Color=[1.00,0.41,0.16])
ylabel("{\itT_m} (days)")
xlim([win_time(1) win_time(end)])
title("d. Annual spectral mean period variation at a representative grid point", FontWeight="normal")
set(gca, "FontSize", 10, "FontName", 'Sans Serif')
% textbox
annotation(gcf,'textbox',...
    [0.652945924132358 0.2386753848663 0.177841868889902 0.279569898152568],...
    'String',{'Linear trend', ...
              "Slope: "+num2str(trd_val*24,'%0.2f')+' hours/year', ...
              "P-Value: "+num2str(p_value,'%0.4f')},...
    'FontSize',10,... 
    'FontName','Sans Serif',...
    'EdgeColor','none');
