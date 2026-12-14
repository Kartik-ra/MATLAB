% manual_exp9.m  -  Experiment 9: control loop evaluation (Kc = 6, tauI = 4)
% Run by typing:  manual_exp9
% Needs: MATLAB, Simulink
load_system('simulink');

m = 'Exp9_Evaluation';
if bdIsLoaded(m), close_system(m,0); end
new_system(m); open_system(m);

add_block('simulink/Sources/Step', [m '/Step'], 'Position',[35 235 65 265]);
set_param([m '/Step'], 'Time','0');
add_block('simulink/Math Operations/Sum', [m '/Error'], 'Position',[120 250 140 270]);
set_param([m '/Error'], 'Inputs','|+-');
add_block('simulink/Ports & Subsystems/Subsystem', [m '/PI Controller'], 'Position',[210 235 270 285]);
Simulink.SubSystem.deleteContents([m '/PI Controller']);
add_block('simulink/Sources/In1', [[m '/PI Controller'] '/In1'], 'Position',[35 43 65 57]);
add_block('simulink/Math Operations/Gain', [[m '/PI Controller'] '/Gain'], 'Position',[100 35 140 65]);
set_param([[m '/PI Controller'] '/Gain'], 'Gain','6');
add_block('simulink/Continuous/Transfer Fcn', [[m '/PI Controller'] '/Transfer Fcn'], 'Position',[190 30 270 70]);
set_param([[m '/PI Controller'] '/Transfer Fcn'], 'Numerator','[4 1]');
set_param([[m '/PI Controller'] '/Transfer Fcn'], 'Denominator','[4 0]');
add_block('simulink/Sinks/Out1', [[m '/PI Controller'] '/Out1'], 'Position',[325 43 355 57]);
add_line([m '/PI Controller'], 'In1/1', 'Gain/1', 'autorouting','on');
add_line([m '/PI Controller'], 'Gain/1', 'Transfer Fcn/1', 'autorouting','on');
add_line([m '/PI Controller'], 'Transfer Fcn/1', 'Out1/1', 'autorouting','on');
add_block('simulink/Math Operations/Sum', [m '/Sum'], 'Position',[340 250 360 270]);
set_param([m '/Sum'], 'Inputs','|++');
add_block('simulink/Sources/Step', [m '/Step1'], 'Position',[285 315 315 345]);
set_param([m '/Step1'], 'Time','0');
add_block('simulink/Continuous/Transfer Fcn', [m '/Transfer Fcn'], 'Position',[410 240 510 280]);
set_param([m '/Transfer Fcn'], 'Numerator','[1]');
set_param([m '/Transfer Fcn'], 'Denominator','[10 11 1]');
add_block('simulink/Sinks/Scope', [m '/Scope'], 'Position',[580 240 620 280]);
add_line(m, 'Step/1', 'Error/1', 'autorouting','on');
add_line(m, 'Error/1', 'PI Controller/1', 'autorouting','on');
add_line(m, 'PI Controller/1', 'Sum/1', 'autorouting','on');
add_line(m, 'Step1/1', 'Sum/2', 'autorouting','on');
add_line(m, 'Sum/1', 'Transfer Fcn/1', 'autorouting','on');
add_line(m, 'Transfer Fcn/1', 'Scope/1', 'autorouting','on');
add_line(m, 'Transfer Fcn/1', 'Error/2', 'autorouting','on');
add_block('simulink/Sources/Clock', [m '/Clock'], 'Position',[230 20 250 40]);
add_block('simulink/Math Operations/Abs', [m '/Abs'], 'Position',[185 75 215 105]);
add_block('simulink/Math Operations/Product', [m '/Product'], 'Position',[285 29 315 61]);
add_block('simulink/Math Operations/Math Function', [m '/Square'], 'Position',[355 170 385 200]);
set_param([m '/Square'], 'Operator','square');
add_block('simulink/Continuous/Integrator', [m '/Integrator'], 'Position',[435 30 465 60]);
add_block('simulink/Continuous/Integrator', [m '/Integrator1'], 'Position',[435 95 465 125]);
add_block('simulink/Continuous/Integrator', [m '/Integrator2'], 'Position',[435 170 465 200]);
add_line(m, 'Error/1', 'Abs/1', 'autorouting','on');
add_line(m, 'Clock/1', 'Product/1', 'autorouting','on');
add_line(m, 'Abs/1', 'Product/2', 'autorouting','on');
add_line(m, 'Product/1', 'Integrator/1', 'autorouting','on');
add_line(m, 'Abs/1', 'Integrator1/1', 'autorouting','on');
add_line(m, 'Error/1', 'Square/1', 'autorouting','on');
add_line(m, 'Square/1', 'Integrator2/1', 'autorouting','on');
add_block('simulink/Sinks/Display', [m '/ITAE Value'], 'Position',[525 30 615 60]);
add_block('simulink/Sinks/Display', [m '/IAE Value'], 'Position',[525 95 615 125]);
add_block('simulink/Sinks/Display', [m '/ISE  Value'], 'Position',[525 170 615 200]);
add_line(m, 'Integrator/1', 'ITAE Value/1', 'autorouting','on');
add_line(m, 'Integrator1/1', 'IAE Value/1', 'autorouting','on');
add_line(m, 'Integrator2/1', 'ISE  Value/1', 'autorouting','on');

set_param(m,'StopTime','100','MaxStep','0.02');
try
    cfg = get_param([m '/Scope'],'ScopeConfiguration');
    cfg.AxesScaling = 'Auto';
catch
end
open_system([m '/Scope']);
sim(m);
save_system(m);
