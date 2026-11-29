%% 1. Define the 1-meter Copper Magnetic Loop
ant = loopCircular;
ant.Radius = 0.5;                 % 0.5 m radius = 1.0 m diameter
ant.Thickness = 0.02;             % 20 mm strip width (~10 mm equivalent pipe diameter)
ant.Conductor = metal('Copper');  % Realistic copper ohmic losses

% Tilt 90 degrees so the loop stands vertically (main lobe up, nulls on horizon)
ant.Tilt = 90;
ant.TiltAxis = [1 0 0];

% Visualize the 3D antenna geometry
figure;
show(ant);
title('1 m Vertical Copper Magnetic Loop');

%% 2. Plot 3D Radiation Pattern at 20.1 MHz
f0 = 20.1e6;
figure;
pattern(ant, f0);
title('3D Radiation Pattern at 20.1 MHz');

%% 3. Calculate Impedance & Inductance across 16–24 MHz
freqs = linspace(16e6, 24e6, 41); % 16 to 24 MHz in 200 kHz steps
Z = impedance(ant, freqs);

R = real(Z);                      % Total resistance (Radiation + Copper Loss)
X = imag(Z);                      % Inductive reactance (Ohms)
L = X ./ (2 * pi * freqs);        % Loop inductance (Henries)

% Plot Resistance and Reactance
figure;
subplot(2,1,1);
plot(freqs/1e6, R, 'LineWidth', 1.5);
grid on; ylabel('Resistance (\Omega)');
title('Loop Input Impedance (16 - 24 MHz)');

subplot(2,1,2);
plot(freqs/1e6, X, 'LineWidth', 1.5);
grid on; xlabel('Frequency (MHz)'); ylabel('Reactance (\Omega)');

% Display key values at 20.1 MHz
[~, idx] = min(abs(freqs - f0));
fprintf('At 20.1 MHz:\n');
fprintf('  Resistance (R) = %.3f Ohms\n', R(idx));
fprintf('  Reactance  (X) = %.2f Ohms\n', X(idx));
fprintf('  Inductance (L) = %.2f uH\n', L(idx)*1e6);