function test_cat06_static()
% Numerical verification of the traction equations.
p = cat06_parameters();
q = cat06_calculate(p);
assert(abs(q.W-2678.13)<1e-8);
assert(abs(q.RR-42.85008)<1e-8);
assert(abs(q.GR-93.465389103869)<1e-8);
assert(abs(q.Fa-2527.777777777778)<1e-8);
assert(abs(q.TTE-2664.093246881647)<1e-8);
assert(abs(q.T_w-248.679784130167)<1e-8);
assert(abs(q.T_avail-420.002916666667)<1e-8);
assert(abs(q.MTT-309.5114841)<1e-8);
assert(q.torqueOK && q.gripOK && q.fullTorqueExceedsGrip);
assert(abs(q.a_demand-p.V_max/p.t_a)<1e-10);
fprintf('Numerical verification passed.\n');
end
