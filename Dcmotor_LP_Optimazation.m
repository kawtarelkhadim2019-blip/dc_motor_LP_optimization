clc; clear; close all;

%% 1. SYSTEM PARAMETERS
R1 = 1;          % Resistance of winding 1 (Ohm)
R2 = 1;          % Resistance of winding 2 (Ohm)

k1 = 0.8;        % Torque constant winding 1 (Nm/A)
k2 = 0.5;        % Torque constant winding 2 (Nm/A)

T_req = 10;      % Required torque (Nm)
I_supply = 25;   % Total current limit (A)

%% 2. PIECEWISE LINEAR MODEL
% Segment slopes (from I^2 approximation)
c_low  = 5;      % slope for 0–5 A
c_high = 20;     % slope for 5–15 A

% Objective function:
% x = [x1 x2 x3 x4]
% x1,x2 -> I1 segments | x3,x4 -> I2 segments
f = [R1*c_low, R1*c_high, R2*c_low, R2*c_high];

%% 3. CONSTRAINTS (A*x <= b)
% Constraint 1: Torque requirement
% k1(I1) + k2(I2) >= T_req  → convert to <=
A_torque = [-k1 -k1 -k2 -k2];
b_torque = -T_req;
% Constraint 2: Total current limit
A_current = [1 1 1 1];
b_current = I_supply;
% Combine constraints
A = [A_torque; A_current];
b = [b_torque; b_current];
%% 4. VARIABLE BOUNDS
% Segment limits enforce piecewise structure
lb = [0 0 0 0];
ub = [5 10 5 10];

%% 5. SOLVE LP (Simplex)
[x_opt, fval] = linprog(f, A, b, [], [], lb, ub);

%% 6. RECONSTRUCT CURRENTS
I1 = x_opt(1) + x_opt(2);
I2 = x_opt(3) + x_opt(4);

%% 7. DISPLAY RESULTS
disp('===== OPTIMIZATION RESULTS =====')

disp('Segment variables [x1 x2 x3 x4]:')
disp(x_opt)

fprintf('I1 = %.4f A\n', I1);
fprintf('I2 = %.4f A\n', I2);
fprintf('Approx. Linear Loss = %.4f\n', fval);
%% 8. TRUE NONLINEAR VALIDATION
% =========================
true_loss = R1*I1^2 + R2*I2^2;
fprintf('True Nonlinear Loss = %.4f\n', true_loss);
error_percent = abs(fval - true_loss)/true_loss * 100;
fprintf('Approximation Error = %.2f %%\n', error_percent);

%% 9. VISUALIZATION
% Generate current range
I = linspace(0,15,100);

% True quadratic loss
true_curve = I.^2;

% Piecewise approximation
approx_curve = zeros(size(I));

for i = 1:length(I)
    if I(i) <= 5
        approx_curve(i) = c_low * I(i);
    else
        approx_curve(i) = c_low*5 + c_high*(I(i)-5);
    end
end
% Plot 1: Approximation vs True
figure(1)
plot(I, true_curve, 'LineWidth', 2); hold on;
plot(I, approx_curve, '--', 'LineWidth', 2);
xlabel('Current (A)');
ylabel('Loss');
title('Piecewise Linear Approximation vs True Quadratic');
legend('True I^2', 'Piecewise Approximation');
grid on;
%% ---- Plot 2: Optimal Operating Points ----
figure(2)
plot(I, true_curve, 'LineWidth', 2); hold on;

plot(I1, I1^2, 'o', 'MarkerSize', 10);
plot(I2, I2^2, 'o', 'MarkerSize', 10);

xlabel('Current (A)');
ylabel('Loss');
title('Optimal Currents on Loss Curve');
legend('I^2 Curve', 'I1 Optimal', 'I2 Optimal');
grid on;