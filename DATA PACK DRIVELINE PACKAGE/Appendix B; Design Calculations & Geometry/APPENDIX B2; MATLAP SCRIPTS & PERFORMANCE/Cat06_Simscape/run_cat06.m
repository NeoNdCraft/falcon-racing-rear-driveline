function resultTable = run_cat06()
% Run the constant-force traction model.
root = fileparts(mfilename('fullpath'));
addpath(root);
[~,p,q] = cat06_report();
model = build_cat06();
result = sim(model);
ts = result.get('v_log');
time = ts.Time;
velocity = reshape(ts.Data,[],1);
expectedAcceleration = q.a_demand;
measuredAcceleration = (velocity(end)-velocity(1))/(time(end)-time(1));
absoluteError = abs(measuredAcceleration-expectedAcceleration);
assert(absoluteError < 1e-4,'Cat06:Validation', ...
    'Acceleration residual exceeds 1e-4 m/s^2.');
acceleration = repmat(measuredAcceleration,size(time));
resultTable = table(time,velocity,acceleration, ...
    'VariableNames',{'Time_s','Velocity_mps','Acceleration_mps2'});
writetable(resultTable,fullfile(root,'results','traction_response.csv'));
save(fullfile(root,'results','traction_response.mat'), ...
    'resultTable','p','q','absoluteError');
fprintf('Acceleration: %.6f m/s^2\n',measuredAcceleration);
fig = figure('Name','Traction response','Color','w');
plot(time,velocity,'LineWidth',1.8);
grid on; xlabel('Time (s)'); ylabel('Velocity (m/s)');
title('Constant-force traction response');
exportgraphics(fig,fullfile(root,'results','traction_response.png'),'Resolution',160);
end

