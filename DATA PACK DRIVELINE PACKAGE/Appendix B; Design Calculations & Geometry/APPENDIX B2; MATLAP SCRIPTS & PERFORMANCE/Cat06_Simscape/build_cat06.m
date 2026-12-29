function model = build_cat06()
% Build the Simscape traction model.
% Requires MATLAB, Simulink and Simscape.
root = fileparts(mfilename('fullpath'));
old = pwd; restore = onCleanup(@() cd(old)); cd(root); %#ok<NASGU>
addpath(root);
if isempty(ver('simulink')) || isempty(ver('simscape'))
    error('Cat06:Dependencies', ['Simulink and Simscape are required. ', ...
        'MATLAB Online availability depends on your licence. ', ...
        'The algebraic audit cat06_report works without these products.']);
end
fprintf('MATLAB %s; building custom Simscape library...\n',version('-release'));
model = 'Cat06_TractionBench';
if bdIsLoaded(model), close_system(model,0); end
if bdIsLoaded('cat06_lib'), close_system('cat06_lib',0); end
ssc_build('cat06');
load_system('cat06_lib'); load_system('nesl_utility');
new_system(model); open_system(model);
p = cat06_parameters(); q = cat06_calculate(p);
mw = get_param(model,'ModelWorkspace');
assignin(mw,'p',p);
assignin(mw,'benchTorque',q.T_w);
assignin(mw,'benchRearFraction',p.rearFraction);
source = [model '/RoadLoad']; mass = [model '/VehicleMass'];
ground = [model '/Ground']; solver = [model '/Solver'];
convert = [model '/Speed to Simulink']; logblock = [model '/Speed log'];
add_block(customBlock('RoadLoad'),source,'Position',[230 135 420 285]);
add_block(customBlock('VehicleMass'),mass,'Position',[500 155 635 260]);
add_block(customBlock('Ground'),ground,'Position',[50 225 110 280]);
add_block('nesl_utility/Solver Configuration',solver,'Position',[45 125 140 175]);
add_block('nesl_utility/PS-Simulink Converter',convert,'Position',[705 185 785 230]);
add_block('simulink/Sinks/To Workspace',logblock,'Position',[855 185 965 230], ...
    'VariableName','v_log','SaveFormat','Timeseries');
set_param(source,'vehicleMass','p.m','gravity','p.g','Crr','p.C_rr', ...
    'gradeSin','sind(p.grade)','Rw','p.R_w','RF','p.RF','mu','p.mu_s', ...
    'rearFrac','benchRearFraction','tauCmd','benchTorque', ...
    'tauAvailable','p.T_max_diff/2');
set_param(mass,'m','p.m');
set_param(convert,'Unit','m/s');
s = get_param(source,'PortHandles'); b = get_param(mass,'PortHandles');
r = get_param(ground,'PortHandles'); c = get_param(convert,'PortHandles');
w = get_param(logblock,'PortHandles');
% Each custom block has precisely one port on each declared side.
add_line(model,r.RConn(1),s.LConn(1),'autorouting','on');
add_line(model,s.RConn(1),b.LConn(1),'autorouting','on');
add_line(model,r.RConn(1),physicalPort(solver),'autorouting','on');
add_line(model,b.RConn(1),c.LConn(1),'autorouting','on');
add_line(model,c.Outport(1),w.Inport(1),'autorouting','on');
set_param(model,'SolverType','Variable-step','Solver','ode23t', ...
    'RelTol','1e-6','AbsTol','1e-8','MaxStep','0.005', ...
    'StopTime','p.testDuration','ReturnWorkspaceOutputs','on');
note = Simulink.Annotation(model, sprintf([ ...
    'CBR600RR | Drive-wheel traction analysis\n', ...
    'Equal wheel torque distribution\n', ...
    'Constant-force test with an ideal grip cap\n', ...
    'Rear normal load is specified in cat06_parameters.m']));
note.Position = [230 15 950 105];
set_param(model,'SimulationCommand','update');
save_system(model,fullfile(root,[model '.slx']));
fprintf('Built and compiled %s.slx\n',model);
end

function path = customBlock(name)
% Header comments intentionally match component filenames.
path = ['cat06_lib/' name];
try
    get_param(path,'Handle');
catch
    candidates = find_system('cat06_lib','SearchDepth',1,'Type','Block');
    match = candidates(strcmpi(cellfun(@(s) get_param(s,'Name'), ...
        candidates,'UniformOutput',false),name));
    if numel(match) ~= 1
        error('Cat06:Library','Cannot locate %s in cat06_lib. Open the generated library.',name);
    end
    path = match{1};
end
end

function h = physicalPort(block)
p = get_param(block,'PortHandles');
h = [p.LConn(:);p.RConn(:)];
assert(numel(h)==1,'Expected one physical port on Solver Configuration.');
end
