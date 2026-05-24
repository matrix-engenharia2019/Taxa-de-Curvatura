% =========================================================================
% SIMULAÇÃO DO ERRO DE ALTITUDE EM VOO TRANSOCEÂNICO
% =========================================================================
clear; clc; close all;

% --- Parâmetros do Sistema ---
R_E = 6371;            % Raio médio da Terra (em quilômetros - km)
V_nos = 500;           % Velocidade típica de cruzeiro (nós)
V = V_nos * 1.852;     % Conversão de nós para km/h (~926 km/h)
t_final = 3;           % Tempo total de simulação: 5 horas (em horas)

% --- Vetor de Tempo e Distância ---
t_horas = linspace(0, t_final, 1000); % Vetor de tempo (horas)
x_km = V .* t_horas;                  % Distância horizontal percorrida (km)

% --- Cálculo do Erro de Altitude (h_erro em km) ---
h_erro_km = (x_km.^2) ./ (2 * R_E);

% --- Definição dos Limites e Escala do Eixo Vertical (Y) ---
limite_y_visual = 100;                 % Força o teto do gráfico a parar em 100 km
vetor_ytick = 0:20:limite_y_visual;    % Define os quadradinhos rígidos de 20 em 20 km

% --- Definição das Escalas dos Eixos Horizontais (X) ---
vetor_xtick_tempo = 0:1:t_final;       % Intervalos de 1 em 1 hora
max_x = max(x_km);
vetor_xtick_dist = 0:1000:max_x;       % Intervalos de 1000 em 1000 km para limpar o eixo X

% =========================================================================
% GERAÇÃO DOS GRÁFICOS (ÚNICA FIGURA COM QUADRADINHOS DE 20 EM 20 KM)
% =========================================================================
figure('Name', 'Análise de Erro de Altitude', 'NumberTitle', 'off');

% --- Gráfico 1: Erro de Altitude em função do Tempo ---
subplot(2, 1, 1);
plot(t_horas, h_erro_km, 'b-', 'LineWidth', 2);
grid on;
title('Erro de Altitude ($h_{\text{erro}}$) em função do Tempo', 'Interpreter', 'latex');
xlabel('Tempo de Voo (horas)', 'Interpreter', 'latex');
ylabel('Erro de Altitude (km)', 'Interpreter', 'latex');
ylim([0 limite_y_visual]);            % Limita a exibição até 100 km
xlim([0 t_final]);
set(gca, 'YTick', vetor_ytick);       % Aplica a escala de 20 em 20 km
set(gca, 'XTick', vetor_xtick_tempo); 

% --- Gráfico 2: Erro de Altitude em função da Distância Horizontal ---
subplot(2, 1, 2);
plot(x_km, h_erro_km, 'r-', 'LineWidth', 2);
grid on;
title('Erro de Altitude ($h_{\text{erro}}$) em função da Distância Horizontal', 'Interpreter', 'latex');
xlabel('Distância Percorrida $\Delta x$ (km)', 'Interpreter', 'latex');
ylabel('Erro de Altitude (km)', 'Interpreter', 'latex');
ylim([0 limite_y_visual]);            % Limita a exibição até 100 km
xlim([0 max_x]);
set(gca, 'YTick', vetor_ytick);       % Aplica a escala de 20 em 20 km
set(gca, 'XTick', vetor_xtick_dist); 

% Ajustes estéticos gerais
sgtitle('Acúmulo de Erro Geométrico por Curvatura Terrestre', 'FontSize', 12, 'FontWeight', 'bold');