%% Stellar Motion and Spectra Analysis
% This script analyzes stellar spectra data to calculate the redshift 
% and radial velocity of multiple stars using the H-alpha line.

clear; clc;

%% 1. Load Data & Define Parameters
load starData; % Contains spectra, starnames, and lambda boundaries
nObs = size(spectra, 1);
lambdaStart = 630.02;
lambdaDelta = 0.14;

% Create wavelength vector
lambdaEnd = lambdaStart + (nObs - 1) * lambdaDelta;
lambda = (lambdaStart:lambdaDelta:lambdaEnd)';

%% 2. Calculate Redshift and Speed for All Stars
[sHa, idx] = min(spectra);
lambdaHa = lambda(idx);
z = (lambdaHa / 656.28) - 1;       % Calculate redshift factor
speed = z * 299792.458;             % Radial velocity in km/s

%% 3. Plot Spectra and Categorize Motion
figure('Name', 'Stellar Spectra Comparison');
for v = 1:7
    s = spectra(:, v);
    if speed(v) <= 0
        % Stars moving toward us (Blueshifted / Stationary)
        plot(lambda, s, "--", 'DisplayName', starnames{v});
    else
        % Stars moving away from us (Redshifted)
        plot(lambda, s, 'LineWidth', 3, 'DisplayName', starnames{v});
    end
    hold on;
end

% Formatting the plot
title('Stellar Spectra Comparison & Redshift Analysis');
xlabel('Wavelength (\nm)');
ylabel('Intensity');
legend(starnames, 'Location', 'best');
grid on;
hold off;

%% 4. Identify Stars Moving Away
movaway = starnames(speed > 0);
disp('Stars moving away from Earth:');
disp(movaway);