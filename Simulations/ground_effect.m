%% 1. Define the 1-meter Vertical Magnetic Loop (Default PEC)
loop = loopCircular;
loop.Radius = 0.5;                 % 1.0 m diameter
loop.Thickness = 0.02;             % 20 mm strip width
loop.Tilt = 90;
loop.TiltAxis = [1 0 0];           % Stand vertically (nulls along Y-axis)

f0 = 20.1e6;

%% 2. Place Loop Above an Infinite Ground Plane (Height = 2.5 m)
h = 2.5;                           % Center height above ground (must be > 0.5 m)
antGround = reflector( ...
    'Exciter', loop, ...
    'Spacing', h, ...
    'GroundPlaneLength', Inf, ...
    'GroundPlaneWidth', Inf);

% Plot 3D Radiation Pattern over ground
figure;
pattern(antGround, f0);
title(sprintf('3D Radiation Pattern at 20.1 MHz (Height = %.1f m)', h));

%% 3. Compare Elevation Patterns at Different Heights (1.5 m, 2.5 m, 3.7 m)
heights = [1.5, 2.5, 3.7];         % 3.7 m is ~lambda/4 for max zenith gain
el = 0:2:180;                      % Define elevation angles (0 to 180 deg)

figure;
hold on;

for i = 1:length(heights)
    antTemp = reflector( ...
        'Exciter', loop, ...
        'Spacing', heights(i), ...
        'GroundPlaneLength', Inf, ...
        'GroundPlaneWidth', Inf);
    
    % Azimuth = 0 deg slices through the main lobe (XZ-plane)
    D = patternElevation(antTemp, f0, 0, 'Elevation', el);
    plot(el, D, 'LineWidth', 1.5, 'DisplayName', sprintf('h = %.1f m', heights(i)));
end

grid on;
xlabel('Elevation Angle (deg) [90^\circ = Straight Up]');
ylabel('Directivity (dBi)');
title('Effect of Height Above Ground on 20.1 MHz Elevation Pattern');
legend('Location', 'southwest');
xlim([0 180]);                     % Upper hemisphere (above ground)
hold off;

%% 4. Check Impedance Shift at Height = 2.5 m
freqs = linspace(16e6, 24e6, 41);
Z_gnd = impedance(antGround, freqs);
[~, idx] = min(abs(freqs - f0));

fprintf('At 20.1 MHz (h = %.1f m above ground):\n', h);
fprintf('  Resistance (R) = %.3f Ohms\n', real(Z_gnd(idx)));
fprintf('  Reactance  (X) = %.2f Ohms\n', imag(Z_gnd(idx)));
fprintf('  Inductance (L) = %.2f uH\n', (imag(Z_gnd(idx))/(2*pi*f0))*1e6);