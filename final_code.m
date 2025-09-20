%PROBLEM: Predicting finland's regional housing price/demand
%LIMITS: ahvenanmaa excluded due to lack of data
close all; clearvars; clc
rng('default'); % Fixed rng

%% CREATING A STRUCT FOR FINLAND'S COUNTIES AND MUNICIPALITIES

% South
uusimaa = {'MK01Uusimaa', 'Askola', 'Espoo', 'Hanko', 'Helsinki', 'Hyvinkää', 'Inkoo', 'Järvenpää', ...
           'Kauniainen', 'Kerava', 'Kirkkonummi', 'Lapinjärvi', 'Lohja', 'Loviisa', 'Myrskylä', ...
           'Mäntsälä', 'Nurmijärvi', 'Pornainen', 'Porvoo', 'Pukkila', 'Raseborg', 'Sipoo', ...
           'Siuntio', 'Tuusula', 'Vantaa', 'Vihti', 'Karkkila'};
varsinais_suomi = {'MK02SouthwestFinland', 'Aura', 'Kaarina', 'Kemiönsaari', 'Koski Tl', 'Kustavi', 'Laitila', ...
                   'Lieto', 'Loimaa', 'Marttila', 'Masku', 'Mynämäki', 'Naantali', 'Nousiainen', 'Oripää', ...
                   'Paimio', 'Parainen', 'Pöytyä', 'Pyhäranta', 'Raisio', 'Rusko', 'Salo', 'Sauvo', ...
                   'Somero', 'Taivassalo', 'Turku', 'Uusikaupunki', 'Vehmaa'};
kanta_hame = {'MK05Kanta-Häme', 'Forssa', 'Hattula', 'Hausjärvi', 'Humppila', 'Hämeenlinna', ...
              'Janakkala', 'Jokioinen', 'Loppi', 'Riihimäki', 'Tammela', 'Ypäjä'};
paijat_hame = {'MK07Päijät-Häme', 'Asikkala', 'Hartola', 'Heinola', 'Hollola', 'Iitti', ...
               'Kärkölä', 'Lahti', 'Orimattila', 'Padasjoki', 'Sysmä'};
kymenlaakso = {'MK08Kymenlaakso', 'Hamina', 'Kouvola', 'Kotka', 'Miehikkälä', 'Pyhtää', 'Virolahti'};
etela_karjala = {'MK09South Karelia', 'Imatra', 'Lappeenranta', 'Lemi', 'Luumäki', 'Parikkala', ...
                 'Rautjärvi', 'Ruokolahti', 'Savitaipale', 'Taipalsaari'};
Finland.South = {uusimaa, varsinais_suomi, kanta_hame, paijat_hame, kymenlaakso, etela_karjala};

% North
keski_pohjanmaa = {'MK16CentralOstrobothnia', 'Halsua', 'Kannus', 'Kaustinen', 'Kokkola', ...
                   'Lestijärvi', 'Perho', 'Toholampi', 'Veteli'};
pohjois_pohjanmaa = {'MK17NorthOstrobothnia', 'Hailuoto', 'Haapajärvi', 'Haapavesi', 'Haukipudas', ...
                     'Ii', 'Kalajoki', 'Kempele', 'Kuusamo', 'Liminka', 'Lumijoki', 'Merijärvi', ...
                     'Muhos', 'Nivala', 'Oulainen', 'Oulu', 'Pudasjärvi', 'Pyhäjoki', 'Pyhäjärvi', ...
                     'Pyhäntä', 'Raahe', 'Reisjärvi', 'Sievi', 'Siikajoki', 'Siikalatva', ...
                     'Taivalkoski', 'Tyrnävä', 'Utajärvi', 'Vaala', 'Ylivieska'};
lappi = {'MK19Lapland', 'Enontekiö', 'Inari', 'Kemi', 'Kemijärvi', 'Keminmaa', 'Kittilä', ...
         'Kolari', 'Muonio', 'Pelkosenniemi', 'Pello', 'Posio', 'Ranua', 'Rovaniemi', 'Salla', ...
         'Savukoski', 'Simo', 'Sodankylä', 'Tervola', 'Tornio', 'Utsjoki', 'Ylitornio'};
Finland.North = {keski_pohjanmaa, pohjois_pohjanmaa, lappi};

% East
etela_savo = {'MK10 South Savo', 'Enonkoski', 'Hirvensalmi', 'Joroinen', 'Juva', 'Kangasniemi', ...
              'Mikkeli', 'Mäntyharju', 'Pertunmaa', 'Pieksämäki', 'Puumala', 'Rantasalmi', ...
              'Ristiina', 'Savonlinna', 'Sulkava'};
pohjois_savo = {'MK11 North Savo', 'Iisalmi', 'Juankoski', 'Kaavi', 'Keitele', 'Kiuruvesi', ...
                'Kuopio', 'Lapinlahti', 'Leppävirta', 'Pielavesi', 'Rautalampi', 'Rautavaara', ...
                'Siilinjärvi', 'Sonkajärvi', 'Suonenjoki', 'Tervo', 'Tuusniemi', 'Varkaus', 'Vieremä'};
pohjois_karjala = {'MK12 North Karelia', 'Ilomantsi', 'Joensuu', 'Juuka', 'Kitee', 'Kontiolahti', ...
                   'Lieksa', 'Liperi', 'Nurmes', 'Outokumpu', 'Polvijärvi', 'Rääkkylä', 'Tohmajärvi'};
kainuu = {'MK18 Kainuu', 'Hyrynsalmi', 'Kajaani', 'Kuhmo', 'Paltamo', 'Puolanka', 'Ristijärvi', ...
          'Sotkamo', 'Suomussalmi'};
Finland.East = {etela_savo, pohjois_savo, pohjois_karjala, kainuu,};

% West
satakunta = {'MK04 Satakunta', 'Eura', 'Eurajoki', 'Harjavalta', 'Huittinen', 'Jämijärvi', ...
             'Kankaanpää', 'Karvia', 'Kokemäki', 'Merikarvia', 'Nakkila', 'Pomarkku', 'Pori', ...
             'Rauma', 'Siikainen', 'Säkylä', 'Ulvila'};
pirkanmaa = {'MK06 Pirkanmaa', 'Akaa', 'Hämeenkyrö', 'Ikaalinen', 'Juupajoki', 'Kangasala', ...
             'Kihniö', 'Kuhmoinen', 'Lempäälä', 'Mänttä-Vilppula', 'Nokia', 'Orivesi', ...
             'Parkano', 'Pirkkala', 'Punkalaidun', 'Pälkäne', 'Ruovesi', 'Sastamala', ...
             'Tampere', 'Urjala', 'Valkeakoski', 'Vesilahti', 'Virrat', 'Ylöjärvi'};
keski_suomi = {'MK13 Central Finland', 'Hankasalmi', 'Joutsa', 'Jyväskylä', 'Jämsä', ...
               'Kannonkoski', 'Karstula', 'Keuruu', 'Kinnula', 'Kivijärvi', 'Konnevesi', ...
               'Kyyjärvi', 'Laukaa', 'Luhanka', 'Multia', 'Muurame', 'Petäjävesi', ...
               'Pihtipudas', 'Saarijärvi', 'Toivakka', 'Uurainen', 'Viitasaari'};
etela_pohjanmaa = {'MK14 South Ostrobothnia', 'Alajärvi', 'Alavus', 'Evijärvi', 'Ilmajoki', ...
                   'Isojoki', 'Isokyrö', 'Jalasjärvi', 'Kauhajoki', 'Kauhava', 'Kuortane', ...
                   'Kurikka', 'Lappajärvi', 'Lapua', 'Seinäjoki', 'Soini', 'Teuva', ...
                   'Vimpeli', 'Ähtäri'};
pohjanmaa = {'MK15 Ostrobothnia', 'Isokyrö', 'Kaskinen', 'Kauhava', 'Korsnäs', ...
             'Kristiinankaupunki', 'Kruunupyy', 'Laihia', 'Luoto', 'Maalahti', 'Mustasaari', ...
             'Närpiö', 'Pedersören kunta', 'Pietarsaari', 'Uusikaarlepyy', 'Vaasa', 'Vöyri'};
Finland.West = {satakunta, pirkanmaa, keski_suomi, etela_pohjanmaa, pohjanmaa};

% gadm data matching english county names
counties = {
    'Uusimaa'
    'Finland Proper'             % Southwest Finland
    'Tavastia Proper'            % Kanta-Häme
    'Päijänne Tavastia'          % Päijät-Häme
    'Kymenlaakso'
    'South Karelia'
    'Central Ostrobothnia'
    'Northern Ostrobothnia'
    'Lapland'
    'Southern Savonia'          % South Savo
    'North Savonia'             % North Savo
    'North Karelia'
    'Kainuu'
    'Satakunta'
    'Pirkanmaa'
    'Central Finland'
    'Southern Ostrobothnia'
    'Ostrobothnia'
};

%% DATA PREPROCESSING

% Read tables
data_dwelling_index = readtable('data/dwelling_index.xlsx'); % target
data_pop23 = readtable('data/pop23.xlsx');  % pre-24 population data
data_pop24 = readtable('data/pop24.xlsx');  % preliminary 24 population data
data_unemployment = readtable('data/unemployment.xlsx');
data_starts = readtable('data/starts.xlsx'); %enterprise starts

% country wide only data
data_salary = readtable('data/salary.xlsx'); 
data_heating = readtable('data/heating.xlsx'); 
data_cpi = readtable('data/cpi.xlsx'); % consumer price index

data_euribor = readtable('data/Euribor_12_m.xlsx', 'Sheet', 2);
data_euribor = convertToMonthly(data_euribor(:,[2 3]));

data_enterprises = readtable('data/enterprises_stock.xlsx'); %quarterly
data_enterprises = convertToMonthly(data_enterprises);

data_pop_original = [data_pop23; data_pop24];
data_pop = convertToRegions(data_pop_original, Finland);

data_unemployment = convertToRegions(data_unemployment, Finland);

data_starts = convertToRegions(data_starts, Finland);

% Remove markings of preliminary data (*)
data_dwelling_index.Var1 = erase(data_dwelling_index.Var1, '*');
data_pop.Var1 = erase(data_pop.Var1, '*');

tables = {data_dwelling_index, data_pop, data_unemployment, data_starts, data_salary, data_heating, data_cpi, data_enterprises, data_euribor};
T = tables{1}(:,1:2);
for i = 2:length(tables)
    T = innerjoin(T, tables{i}(:,1:2), 'Keys', {'Var1'});
end
T = innerjoin(T, data_heating(:,[1 3])); % large building heating costs in same table
T.(7) = str2double(T{:,7});   % strings to numerical
T.(11) = str2double(T{:,11});

T.Properties.VariableNames(1:end) = {'time', 'target', 'population', 'unemployment', ...
    'enterprise starts', 'salary', 'small heating costs', 'CPI', 'enterprises stocks', 'euribor', 'large heating costs'};
    
T = T(1:60,:); % keep only data from 2020M1-2024M12

%% DATA VISUALIZATIONS

% Convert to datetime format
years = str2double(extractBefore(T.time, 'M')); % Get year
months = str2double(extractAfter(T.time, 'M')); % Get month
T.time = datetime(years, months, ones(size(years)));

% Line plots of all variables
figure;
subplot(3,4,1);
plot(T.time, T.target);
title('Price index of old dwellings, 2020=100');
subplot(3,4,2);
plot(T.time, T.population);
title('Population');
subplot(3,4,3);
plot(T.time, T.unemployment);
title('Unemployment');
subplot(3,4,4);
plot(T.time, T.("enterprise starts"));
title('Enterprise starts');
subplot(3,4,5);
plot(T.time, T.salary);
title('Salary index, 2021=100');
subplot(3,4,6);
plot(T.time, T.("small heating costs"));
title('Heating costs in small apartments (eur/MWh)');
subplot(3,4,7);
plot(T.time, T.CPI);
title('Consumer price index');
subplot(3,4,8);
plot(T.time, T.("enterprises stocks"));
title('Stock of enterprises');
subplot(3,4,9);
plot(T.time, T.("euribor"));
title('Euribor (%)');
subplot(3,4,10);
plot(T.time, T.("large heating costs"));
title('Heating costs in large apartments (eur/MWh)');

% Correlation matrix
vars1 = T.Properties.VariableNames(2:end);
C_ = corr(table2array(T(:, 2:end)));
isupper = logical(triu(ones(size(C_)),1));
C_(isupper) = NaN;
figure;
h = heatmap(vars1, vars1, C_, ...
    'Colormap', parula, ...
    'ColorbarVisible', 'on');
title('Pairwise Correlation Between Variables');
h.CellLabelFormat = '%.2f';

%% DEFINE TRAINING AND TEST SETS
Y = T{:, 2}; % Target

lag_index = 1:12;
train_index = 13:48;
test_index = 49:60;

predictor_variables = T.Properties.VariableNames(3:end);
X_raw = T{:, predictor_variables}; 

X_raw_train = X_raw(train_index, :);
X_raw_test = X_raw(test_index, :);
Y_past = Y(lag_index);
Y_train = Y(train_index);
Y_test = Y(test_index);

lags = [3, 6, 12]; 
for lag = lags
    lagged_index = [2 3 6 7 8]; % varibles to add lags for
    lagged_names = strcat(predictor_variables(lagged_index), "_lag", string(lag));
    predictor_variables = [predictor_variables, lagged_names];

    X_lagged_train = X_raw(train_index(1)-lag:train_index(end)-lag, (lagged_index)); 
    X_lagged_test = X_raw(test_index(1)-lag:test_index(end)-lag, (lagged_index));
    X_raw_train = [X_raw_train, X_lagged_train]; 
    X_raw_test = [X_raw_test, X_lagged_test]; 
end
X_raw = [X_raw_train; X_raw_test];

n_predictors = length(predictor_variables);

mu = mean(X_raw_train);
sigma = std(X_raw_train);
X_train = (X_raw_train - mu) ./ sigma;  % Standardized training data
X_test = (X_raw_test - mu) ./ sigma;    % Standardized test data using training stats

%% REGRESSION

lambda_values = logspace(-5, 3, 100); % for ridge and lasso

% Linear Regression 
linear_mdl = fitlm(X_train, Y_train);
linear_pred = predict(linear_mdl, X_test);
rmse_linear = sqrt(mean((Y_test - linear_pred).^2));

% Ridge Regression 
mse_values_ridge = zeros(100, 1);
for i = 1:100
    b = ridge(Y_train, X_train, lambda_values(i), 0); % scaled=0 
    Y_val_pred = [ones(size(X_test,1),1), X_test] * b;
    mse_values_ridge(i) = immse(Y_test, Y_val_pred);
end
[best_mse_ridge, best_idx] = min(mse_values_ridge);
best_lambda_ridge = lambda_values(best_idx);
fprintf('\nSelected Optimal Ridge lambda: %d\n', best_lambda_ridge); 

final_ridge = ridge(Y_train, X_train, best_lambda_ridge, 0);
Y_pred_ridge = [ones(size(X_test,1),1), X_test] * final_ridge;
rmse_ridge = sqrt(immse(Y_test, Y_pred_ridge));

% Lasso Regression 
mse_values_lasso = zeros(100, 1);
for i = 1:100
    [B, FitInfo] = lasso(X_train, Y_train, 'Lambda', lambda_values(i)); 
    Y2_val_pred = FitInfo.Intercept + X_test * B;
    mse_values_lasso(i) = immse(Y_test, Y2_val_pred);
end
[best_mse_lasso, best_idx] = min(mse_values_lasso);
best_lambda_lasso = lambda_values(best_idx);
fprintf('\nSelected Optimal Lasso Lambda: %.2e\n', best_lambda_lasso);

final_lasso = lasso(X_train, Y_train, 'Lambda', best_lambda_lasso);
Y_pred_lasso = X_test * final_lasso + FitInfo.Intercept;
rmse_lasso = sqrt(immse(Y_test, Y_pred_lasso));

% Principal Component Regression (PCR)
[coeff, score, ~, ~, explained] = pca(X_train, 'Centered', true);

mse_values_pcr = zeros(n_predictors, 1);
for k = 1:n_predictors 
    X_val_pca = (X_test - mean(X_train)) * coeff(:,1:k);
    mdl = fitlm(score(:,1:k), Y_train);
    Y3_val_pred = predict(mdl, X_val_pca);
    mse_values_pcr(k) = immse(Y_test, Y3_val_pred);
end

[best_mse_pcr, best_ncomp] = min(mse_values_pcr);
fprintf('\nSelected Optimal number of components: %d\n', best_ncomp);

[coeff_full, score_full] = pca(X_train, 'NumComponents', best_ncomp);
final_pcr = fitlm(score_full, Y_train);
X_test_pca_final = (X_test - mean(X_train)) * coeff(:, 1:best_ncomp);
Y_pred_pcr = predict(final_pcr, X_test_pca_final);
rmse_pcr = sqrt(immse(Y_test, Y_pred_pcr));

%% VISUALIZE MODEL OPTIMIZATION

figure; % Finding best Ridge Lambda
semilogx(lambda_values, mse_values_ridge);
hold on;
scatter(best_lambda_ridge, best_mse_ridge, 100, 'r', 'filled');
xlabel('Lambda');
ylabel('Validation MSE');
title('Ridge Validation MSE');

figure; % Finding best Lasso Lambda
semilogx(lambda_values, mse_values_lasso);
hold on;
scatter(best_lambda_lasso, best_mse_lasso, 100, 'r', 'filled');
xlabel('Lambda');
ylabel('Validation MSE');
title('Lasso Validation MSE');

figure; % Finding best PCR number of components
plot(1:n_predictors, mse_values_pcr, '-o');
xlabel('Number of Principal Components');
ylabel('Validation MSE');
title(sprintf('Principal Component Regression'));
grid on;
hold on;
scatter(best_ncomp, best_mse_pcr, 100, 'r', 'filled');


%% VISUALIZE REGRESSIONS

figure; % All regressions
year_labels = arrayfun(@(i) sprintf('%d', 2020 + i - 1), 1:6, 'UniformOutput', false);
hold on;
plot(1:60, [Y_past; Y_train; Y_test], '-', 'MarkerSize', 8, 'Color', 'k', ...
    'LineWidth', 1.5, 'DisplayName', 'Data'); % Plot Data
plot(test_index, linear_pred, '-', 'MarkerSize', 8, 'Color', 'b', ...
    'LineWidth', 1.5, 'DisplayName', 'Linear'); % Plot Linear
plot(test_index, Y_pred_ridge, '-', 'MarkerSize', 8, 'Color', 'g', ...
    'LineWidth', 1.5, 'DisplayName', 'Ridge'); % Plot Ridge
plot(test_index, Y_pred_lasso, '-', 'MarkerSize', 8, 'Color', 'm', ...
    'LineWidth', 1.5, 'DisplayName', 'Lasso'); % Plot Lasso
plot(test_index, Y_pred_pcr, '-', 'MarkerSize', 8, 'Color', 'r', ...
    'LineWidth', 1.5, 'DisplayName', 'PCR'); % Plot PCR
xline(48, '--r', 'Label', 'Train/Test data split', 'HandleVisibility', 'off', 'LineWidth', 2);
legend();
xlabel('Year');
ylabel('Old dwellings price index');
title('Predicting old dwellings of housing companies price index for year 2024');
xticks(1:12:length(Y)); % year positions
xticklabels(year_labels); % year numbers
grid on;

%% VISUALIZE SORTED COEFFICIENT MATRIX

model_names = {'Linear', 'Ridge', 'Lasso'}; %exclude pcr 

% Remove intercept (lasso already excludes intercept)
coef_matrix = [linear_mdl.Coefficients.Estimate(2:end), final_ridge(2:end), final_lasso];

[~, sort_idx] = sort(abs(coef_matrix(:, 2)), 'descend');  % sort by ridge model
sorted_predictors = predictor_variables(sort_idx);
sorted_coef_matrix = coef_matrix(sort_idx, :);

figure; % Sorted coefficient matrix
bar(sorted_coef_matrix);
set(gca, 'XTickLabel', sorted_predictors, 'XTick', 1:length(sorted_predictors));
xtickangle(45);
legend(model_names, 'Location', 'best');
ylabel('Coefficient');
title('Coefficient of Predictors sorted by their Ridge values');
grid on;

%% REGRESSION METRICS 

errors_all_test=[rmse_linear; rmse_ridge; rmse_lasso; rmse_pcr];
model_names = {'Linear', 'Ridge(\lambda optimized)', 'Lasso (\lambda optimized)', 'PCR'};

figure;
plot(errors_all_test, '-o')
title('Model RMSEs over test data')
set(gca, 'XTick', 1:length(model_names), 'XTickLabel', model_names)
xlabel('Models')
ylabel('RMSE')

mae_linear = mean(abs(Y_test - linear_pred)); 
mse_linear = immse(Y_test, linear_pred); 
r2_linear = 1 - sum((Y_test - linear_pred).^2) / sum((Y_test - mean(Y_test)).^2); 

mae_ridge = mean(abs(Y_test - Y_pred_ridge));
mse_ridge = immse(Y_test, Y_pred_ridge); 
r2_ridge = 1 - sum((Y_test - Y_pred_ridge).^2) / sum((Y_test - mean(Y_test)).^2); 

mae_lasso = mean(abs(Y_test - Y_pred_lasso)); 
mse_lasso = immse(Y_test, Y_pred_lasso);
r2_lasso = 1 - sum((Y_test - Y_pred_lasso).^2) / sum((Y_test - mean(Y_test)).^2); 

mae_pcr = mean(abs(Y_test - Y_pred_pcr)); 
mse_pcr = immse(Y_test, Y_pred_pcr); 
r2_pcr = 1 - sum((Y_test - Y_pred_pcr).^2) / sum((Y_test - mean(Y_test)).^2); 

fprintf('MAE linear: %.4f\n', mae_linear);
fprintf('MSE linear: %.4f\n', mse_linear);
fprintf('RMSE linear: %.4f\n', rmse_linear);
fprintf('R² Score linear: %.4f\n', r2_linear);

fprintf('MAE ridge: %.4f\n', mae_ridge);
fprintf('MSE ridge: %.4f\n', mse_ridge);
fprintf('RMSE ridge: %.4f\n', rmse_ridge);
fprintf('R² Score ridge: %.4f\n', r2_ridge);

fprintf('MAE lasso: %.4f\n', mae_lasso);
fprintf('MSE lasso: %.4f\n', mse_lasso);
fprintf('RMSE lasso: %.4f\n', rmse_lasso);
fprintf('R² Score lasso: %.4f\n', r2_lasso);

fprintf('MAE pcr: %.4f\n', mae_pcr);
fprintf('MSE pcr: %.4f\n', mse_pcr);
fprintf('RMSE pcr: %.4f\n', rmse_pcr);
fprintf('R² Score pcr: %.4f\n', r2_pcr);

%% K-MEANS CLUSTERING

% Unmodified stocks and population tables
stock = convertToCounties(data_enterprises(1:60,:), Finland);
population = convertToCounties(data_pop_original(1:60,:), Finland);

dates = stock(:, 1); 
stocks_data = stock{:, 2:end};
population_data = population{:, 2:end};
per_capita_data = stocks_data ./ population_data;

per_capita_table = array2table(per_capita_data, 'VariableNames', stock.Properties.VariableNames(2:end));
per_capita_table = [dates per_capita_table(:,2:end)];
per_capita = table2array(per_capita_table(1:60,2:end))';

% Optimal cluster number evaluation
kList = 2:18;
C = kmeans(per_capita, 18);
E = evalclusters(C, 'kmeans', 'silhouette', 'KList', kList);
optimalK = E.OptimalK;
figure;
plot(E)
title('Silhouette score evaluation for choosing cluster amount (K)');

k = 7; % 7 chosen as the best cluster number visually and using silhoutte scores
[cluster_idx, C] = kmeans(per_capita, k);

cluster_scores = mean(C, 2); 
[~, rank_order] = sort(cluster_scores, 'descend');  % Higher = better

ranked_cluster_idx = zeros(size(cluster_idx));
for i = 1:k
    ranked_cluster_idx(cluster_idx == rank_order(i)) = i;
end

disp("Cluster assignments for each region:");
disp(ranked_cluster_idx);

[coeff, score, ~] = pca(per_capita); %2D reduction
figure;
gscatter(score(:,1), score(:,2), ranked_cluster_idx);
xlabel('Principal Component 1');
ylabel('Principal Component 2');
title('Cluster Visualization using PCA');
grid on;

%% VISUALIZE CLUSTERING ON MAP

map = shaperead('data/gadm41_FIN_2.shp'); % counties/maakunnat map data

% Combine gadm data inconsistencies to create proper county data
f = find(strcmp({map.NAME_2}, 'Päijänne Tavastia'));
map = combineRegions(map, f); % Päijänne tavastia county mentions combined
i  = find(strcmp({map.NAME_2}, 'Eastern Uusimaa'));
j = find(strcmp({map.NAME_2}, 'Uusimaa'));
map = combineRegions(map, [i j]); % Uusimaa parts combined

% Create custom colormap: red (low) to green (high)
cmap = [linspace(0, 1, k)', linspace(1, 0, k)', zeros(k,1)]; 
colors = cmap(ranked_cluster_idx, :); % each idx entry maps to a color

region_names_in_struct = {map.NAME_2};
new_order = zeros(length(counties), 1);
used = false(size(region_names_in_struct));

for i = 1:length(counties)
    matches = strcmp(counties{i}, region_names_in_struct);
    index = find(matches & ~used, 1);
    new_order(i) = index;
    used(index) = true;
end
map = map(new_order);

figure;
ax = axes;
hold (ax, "on");
axis equal

for i = 1:length(map)
    lat = map(i).Y;
    lon = map(i).X;
    mapshow(map(i), ...
        'DisplayType', 'polygon', ...
        'FaceColor', colors(i,:), ...
        'FaceAlpha', 0.7, ...
        'EdgeColor', 'k', ...
        'LineWidth', 0.5);
end
title('Finlands counties clustered by their enterprises stock prices');

%% FUNCTIONS
% all custom functions used in the above code

function converted = convertToRegions(T, countyStruct)
% Converts county-level data to region-level
    base_cols = T(:, 1:2);      % months + national total
    county_data = T(:, 3:end);  % County level columns

    regions = {'South', 'North', 'East', 'West'};
    region_table = array2table(zeros(height(T), numel(regions)), 'VariableNames', regions);

    for r = 1:numel(regions)
        region_name = regions{r};
        counties_in_region = countyStruct.(region_name);  
        
        for i = 1:numel(counties_in_region)
            municipalities = counties_in_region{i};  % list of municipalities in a county
            for j = 1:numel(municipalities)
                municipality = municipalities{j};
                if ismember(municipality, county_data.Properties.VariableNames)
                    region_table.(region_name) = region_table.(region_name) + county_data.(municipality);
                end
            end
        end
    end

    converted = [base_cols region_table];
end

function converted = convertToCounties(T, regionStruct)
% Converts municipality-level data to county-level
    base_col = T(:, 1:2);  % months + national total
    data = T(:, 3:end);    % municipality-level columns

    county_data = data(:, []);
    region_names = fieldnames(regionStruct);
    for r = 1:numel(region_names)
        region = region_names{r};
        counties = regionStruct.(region);

        for i = 1:numel(counties)
            items = counties{i};
            county_name = items{1};
            municipalities = items(2:end);

            valid_municipalities = intersect(municipalities, data.Properties.VariableNames);
            if ~isempty(valid_municipalities)
                county_data.(county_name) = sum(data{:, valid_municipalities}, 2, 'omitnan');
            end
        end
    end
    converted = [base_col county_data];
end

function monthly_table = convertToMonthly(data_table)
%Converts quarterly or different monthly format data to "2020M1" format
    date_labels = string(data_table.(1));  
    
    if contains(date_labels(1), 'Q') %quarterly
        q_year = str2double(extractBefore(date_labels, 'Q'));
        q_quarter = str2double(extractAfter(date_labels, 'Q'));
        base_dates = datetime(q_year, (q_quarter - 1) * 3 + 1, 1); 

        data = data_table{:, 2:end};
        repeated_data = repelem(data, 3, 1); %repeat quarter 3 times

        month_dates = [];
        for i = 1:length(base_dates)
            m1 = base_dates(i);
            month_dates = [month_dates; m1; m1 + calmonths(1); m1 + calmonths(2)];
        end
        month_labels = arrayfun(@(x) sprintf('%dM%02d', year(x), month(x)), month_dates, 'UniformOutput', false);

    else % Handle 'Jan 2000' format
        base_dates = datetime(date_labels, 'InputFormat', 'MMM yyyy');
        data = data_table{:, 2:end};
        month_labels = arrayfun(@(x) sprintf('%dM%02d', year(x), month(x)), base_dates, 'UniformOutput', false);
        repeated_data = data;  % no repeats like with quarters
    end

    variable_names = data_table.Properties.VariableNames(2:end);
    monthly_table = array2table(repeated_data, 'VariableNames', variable_names);
    monthly_table.Var1 = month_labels;
    monthly_table = movevars(monthly_table, 'Var1', 'Before', 1);
end

function finland = combineRegions(finland, idx)
%Combines multiple regions in a structure array into one.
    if numel(idx) < 2
        warning('Need at least two indices to combine.');
        return;
    end
    combined_X = []; combined_Y = [];
    all_x = [];  all_y = [];

    for k = 1:numel(idx)
        region = finland(idx(k));
        combined_X = [combined_X, region.X, NaN];
        combined_Y = [combined_Y, region.Y, NaN];
        all_x = [all_x, region.X];
        all_y = [all_y, region.Y];
    end

    combined_BoundingBox = [min(all_x), min(all_y); max(all_x), max(all_y)];
    combined_region = finland(idx(end));
    combined_region.X = combined_X;
    combined_region.Y = combined_Y;
    combined_region.BoundingBox = combined_BoundingBox;

    finland(idx) = [];                % remove originals
    finland(end+1) = combined_region; % append combined region
end
