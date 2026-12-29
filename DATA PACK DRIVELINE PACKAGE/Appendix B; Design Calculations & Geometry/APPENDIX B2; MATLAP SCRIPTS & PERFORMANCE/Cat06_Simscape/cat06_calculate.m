function q = cat06_calculate(p, rearFraction)
% Drive-wheel force, torque and grip calculations.
if nargin < 2, rearFraction = p.rearFraction; end
validateattributes(rearFraction, {'numeric'}, {'scalar','>',0,'<=',1});
q.W = p.m*p.g;
q.RR = q.W*p.C_rr;
q.GR = q.W*sind(p.grade);
q.Fa = p.m*p.V_max/p.t_a;
q.TTE = q.RR+q.GR+q.Fa;
q.T_w = 0.5*q.TTE*p.R_w*p.RF;
q.MTT = 0.5*q.W*p.mu_s*p.R_w*rearFraction;
q.T_avail = p.T_max_diff/2;
q.T_used_full = min(q.T_avail,q.MTT);
% Convert usable wheel torque to force using the resistance factor.
q.a_full = (2*q.T_used_full/(p.R_w*p.RF)-q.RR-q.GR)/p.m;
q.a_demand = (2*min(q.T_w,q.MTT)/(p.R_w*p.RF)-q.RR-q.GR)/p.m;
q.targetAcceleration = p.V_max/p.t_a;
q.minimumRearFraction = q.T_w/(0.5*q.W*p.mu_s*p.R_w);
q.torqueOK = q.T_avail >= q.T_w;
q.gripOK = q.MTT >= q.T_w;
q.fullTorqueExceedsGrip = q.T_avail > q.MTT;
end
