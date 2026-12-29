function [summary,p,q] = cat06_report()
% Drive-wheel force and torque calculations.
root = fileparts(mfilename('fullpath'));
dest = fullfile(root,'results');
if ~exist(dest,'dir'), mkdir(dest); end
p = cat06_parameters();
q = cat06_calculate(p);
quantity = ["Vehicle weight";"Rolling resistance";"Grade resistance"; ...
    "Acceleration force";"Total tractive effort"; ...
    "Required wheel torque";"Available wheel torque";"Wheel grip limit"];
value = [q.W;q.RR;q.GR;q.Fa;q.TTE;q.T_w;q.T_avail;q.MTT];
unit = ["N";"N";"N";"N";"N";"N m";"N m";"N m"];
summary = table(quantity,value,unit,'VariableNames',{'Quantity','Value','Unit'});
fprintf('\nDrive-wheel traction analysis\n');
disp(summary);
fprintf('Torque demand within available torque: %d\n',q.torqueOK);
fprintf('Torque demand within grip limit: %d\n',q.gripOK);
fprintf('Full available torque exceeds grip: %d\n',q.fullTorqueExceedsGrip);
writetable(summary,fullfile(dest,'traction_results.csv'));
save(fullfile(dest,'traction_results.mat'),'p','q','summary');
fig = figure('Name','Drive-wheel torque','Color','w');
bar([q.T_w q.T_avail q.MTT]);
xticklabels({'Required torque','Available torque','Grip limit'});
ylabel('Torque per wheel (N m)');
title('Drive-wheel torque'); grid on;
exportgraphics(fig,fullfile(dest,'wheel_torque.png'),'Resolution',160);
end
