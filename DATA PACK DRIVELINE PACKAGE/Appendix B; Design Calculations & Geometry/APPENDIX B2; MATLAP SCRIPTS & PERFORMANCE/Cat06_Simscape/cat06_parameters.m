function p = cat06_parameters()
% Vehicle and traction parameters.
p.T_max_diff = 840.005833333333; % Differential input torque [N*m]
p.m = 273;                     % Vehicle mass including driver [kg]
p.C_rr = 0.016;                % Rolling resistance coefficient [-]
p.V_max = 100/3.6;             % Target velocity [m/s]
p.t_a = 3;                    % Acceleration interval [s]
p.grade = 2;                  % Road inclination [deg]
p.R_w = 0.1778;                % Tyre rolling radius [m]
p.RF = 1.050;                  % Resistance factor [-]
p.mu_s = 1.3;                  % Tyre-road friction coefficient [-]
p.g = 9.81;                   % Gravitational acceleration [m/s^2]
p.rearFraction = 1;            % Rear normal load / vehicle weight [-]
% rearFraction = 1 assumes all vehicle weight acts on the driven axle.
p.testDuration = 0.25;         % Constant-force test duration [s]
end
