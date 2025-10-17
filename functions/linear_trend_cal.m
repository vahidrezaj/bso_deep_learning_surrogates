function [trd_val, p_value, lin_trd] = linear_trend_cal(ts, date_in)
% compute linear trend and p-value of the trend
if nargin == 2 && isa(date_in,"datetime")
    date_in = decimal_year(date_in);
else
    date_in = linspace(0,1, length(ts));
end

% Fit linear polynomial
[p, S] = polyfit(date_in, ts, 1);
trd_val = p(1);

% Evaluate fitted values and residuals
lin_trd = polyval(p, date_in, S);

% Degrees of freedom
n = length(date_in);
dof = n - 2;

% Residuals
residuals = ts - lin_trd;
RSS = sum(residuals.^2);

% Estimate variance of residuals
s2 = RSS / dof;

% Variance-covariance matrix of coefficients
Rinv = inv(S.R);
covb = s2 * (Rinv * Rinv');

% Standard error of slope (second coefficient)
SE_slope = sqrt(covb(1,1));

% t-statistic for slope
t_stat = p(1) / SE_slope;

% Two-tailed p-value from t-distribution
p_value = 2 * (1 - tcdf(abs(t_stat), dof));
end


function dyear = decimal_year(date_in)
year_in = year(date_in);

ndays = 365*ones(size(year_in));
ndays(day(datetime(year_in, 2, 29)) == 29) = 366;

firstDayofYear = datetime(year_in, ones(size(year_in)), ones(size(year_in)));

dayofyear = date_in - firstDayofYear;

% Calculate the decimal year
dyear = year_in + dayofyear./hours(ndays*24);
end