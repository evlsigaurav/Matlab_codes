%%
% This code allows you to tune the tunneling resistance of different type
% of MTJs at various temperatures, technologies, and sensing voltages

%%
clc
clear all
close all

%%
F = 1;                  % resistance factor
V = -0.65:0.01:0.65;    % sensing voltage (V)
T = 300;                % Temperature (K)

%% Barrier parameters
S = 1.1e-12;                            % Spin independent conductance factor
d = 1;                                 % Tunneling barrier thickness
bh = 0.39;                              % Tunneling barrier height
Vh = 0.75;                              % voltage at which TMR drops by half
TMR0 = 1.5;                             % TMR at zero voltage and zero temperature
Lambda = 1.387 * 10^-4 * d / sqrt(bh);  % Temperature dependency factor

%% Size parameters
r = 75e-7;              % MTJ radius
A = pi * r^2;           % MTJ area

%% 
G0 = ((3.16*10^10)*sqrt(bh)/d) * exp(-1.025 * d * sqrt(bh)) * A * F; % 1/ohm

%%
GT  = G0 * Lambda * T ./ sin(Lambda .* T);

%%
TMR = TMR0 ./ (1+(V./Vh).^2);
C0 = 1/(2+2*TMR0);
C1 = 0.0/(2+2*TMR0);
C2 = 1.1/(2+2*TMR0);
GTV = (C0 + C1 * V + C2 * V.^2) .* GT + S*T.^1.33;

%% Resistance
figure(1)
Theta = pi;
G = GTV .* (2 + TMR .* (1 + cos(Theta)));
Rap = 1./G;
plot(V,Rap)
hold on

Theta = 0;
G = GTV .* (2 + TMR .* (1 + cos(Theta)));
Rp = 1./G;
plot(V,Rp)

xlabel('Sensing voltage (V)')
ylabel('MTJ resistance at P and AP states (\Omega)')

%% TMR

figure(2)
plot(V,(Rap-Rp)./Rp)
xlabel('Sensing voltage (V)')
ylabel('TMR')
clear all
close all

%%
F = 1;                  % resistance factor
V = -0.65:0.01:0.65;    % sensing voltage (V)
T = 300;                % Temperature (K)

%% Barrier parameters
S = 1.1e-12;                            % Spin independent conductance factor
d = 1;                                 % Tunneling barrier thickness
bh = 0.39;                              % Tunneling barrier height
Vh = 0.75;                              % voltage at which TMR drops by half
TMR0 = 1.5;                             % TMR at zero voltage and zero temperature
Lambda = 1.387 * 10^-4 * d / sqrt(bh);  % Temperature dependency factor

%% Size parameters
r = 75e-7;              % MTJ radius
A = pi * r^2;           % MTJ area

%% 
G0 = ((3.16*10^10)*sqrt(bh)/d) * exp(-1.025 * d * sqrt(bh)) * A * F; % 1/ohm

%%
GT  = G0 * Lambda * T ./ sin(Lambda .* T);

%%
TMR = TMR0 ./ (1+(V./Vh).^2);
C0 = 1/(2+2*TMR0);
C1 = 0.0/(2+2*TMR0);
C2 = 1.1/(2+2*TMR0);
GTV = (C0 + C1 * V + C2 * V.^2) .* GT + S*T.^1.33;

%% Resistance
figure(1)
Theta = pi;
G = GTV .* (2 + TMR .* (1 + cos(Theta)));
Rap = 1./G;
plot(V,Rap)
hold on

Theta = 0;
G = GTV .* (2 + TMR .* (1 + cos(Theta)));
Rp = 1./G;
plot(V,Rp)

xlabel('Sensing voltage (V)')
ylabel('MTJ resistance at P and AP states (\Omega)')

%% TMR

figure(2)
plot(V,(Rap-Rp)./Rp)
xlabel('Sensing voltage (V)')
ylabel('TMR')