% manual_exp10.m  -  Experiment 10: Cohen-Coon and Ziegler-Nichols tuning
% Run by typing:  manual_exp10
% Needs: MATLAB, Simulink
load_system('simulink');

m = 'Exp10_CC_ZN';
if bdIsLoaded(m), close_system(m,0); end
new_system(m); open_system(m);

add_block('simulink/Sources/Step', [m '/Step'], 'Position',[35 105 65 135]);
set_param([m '/Step'], 'Time','0');

% ----- CC Method subsystem (Figure 10.2)
add_block('simulink/Ports & Subsystems/Subsystem', [m '/CC Method'], 'Position',[200 50 300 190]);
Simulink.SubSystem.deleteContents([m '/CC Method']);
add_block('simulink/Sources/In1', [[m '/CC Method'] '/In1'], 'Position',[25 253 55 267]);
add_block('simulink/Math Operations/Sum', [[m '/CC Method'] '/Error'], 'Position',[120 250 140 270]);
set_param([[m '/CC Method'] '/Error'], 'Inputs','|+-');
add_block('simulink/Ports & Subsystems/Subsystem', [[m '/CC Method'] '/PI Controller'], 'Position',[210 235 270 285]);
Simulink.SubSystem.deleteContents([[m '/CC Method'] '/PI Controller']);
add_block('simulink/Sources/In1', [[[m '/CC Method'] '/PI Controller'] '/In1'], 'Position',[35 43 65 57]);
add_block('simulink/Math Operations/Gain', [[[m '/CC Method'] '/PI Controller'] '/Gain'], 'Position',[100 35 140 65]);
set_param([[[m '/CC Method'] '/PI Controller'] '/Gain'], 'Gain','0.983');
add_block('simulink/Continuous/Transfer Fcn', [[[m '/CC Method'] '/PI Controller'] '/Transfer Fcn'], 'Position',[190 30 270 70]);
set_param([[[m '/CC Method'] '/PI Controller'] '/Transfer Fcn'], 'Numerator','[1.14 1]');
set_param([[[m '/CC Method'] '/PI Controller'] '/Transfer Fcn'], 'Denominator','[1.14 0]');
add_block('simulink/Sinks/Out1', [[[m '/CC Method'] '/PI Controller'] '/Out1'], 'Position',[325 43 355 57]);
add_line([[m '/CC Method'] '/PI Controller'], 'In1/1', 'Gain/1', 'autorouting','on');
add_line([[m '/CC Method'] '/PI Controller'], 'Gain/1', 'Transfer Fcn/1', 'autorouting','on');
add_line([[m '/CC Method'] '/PI Controller'], 'Transfer Fcn/1', 'Out1/1', 'autorouting','on');
add_block('simulink/Math Operations/Sum', [[m '/CC Method'] '/Sum'], 'Position',[340 250 360 270]);
set_param([[m '/CC Method'] '/Sum'], 'Inputs','|++');
add_block('simulink/Sources/Step', [[m '/CC Method'] '/Step'], 'Position',[285 315 315 345]);
set_param([[m '/CC Method'] '/Step'], 'Time','0');
add_block('simulink/Continuous/Transfer Fcn', [[m '/CC Method'] '/Transfer Fcn'], 'Position',[400 240 480 280]);
set_param([[m '/CC Method'] '/Transfer Fcn'], 'Numerator','[1]');
set_param([[m '/CC Method'] '/Transfer Fcn'], 'Denominator','[1 1]');
add_block('simulink/Continuous/Transport Delay', [[m '/CC Method'] '/Transport Delay'], 'Position',[540 240 580 280]);
set_param([[m '/CC Method'] '/Transport Delay'], 'DelayTime','1');
add_block('simulink/Sources/Clock', [[m '/CC Method'] '/Clock'], 'Position',[230 20 250 40]);
add_block('simulink/Math Operations/Abs', [[m '/CC Method'] '/Abs'], 'Position',[185 75 215 105]);
add_block('simulink/Math Operations/Product', [[m '/CC Method'] '/Product'], 'Position',[285 29 315 61]);
add_block('simulink/Math Operations/Math Function', [[m '/CC Method'] '/Square'], 'Position',[355 170 385 200]);
set_param([[m '/CC Method'] '/Square'], 'Operator','square');
add_block('simulink/Continuous/Integrator', [[m '/CC Method'] '/Integrator'], 'Position',[435 30 465 60]);
add_block('simulink/Continuous/Integrator', [[m '/CC Method'] '/Integrator1'], 'Position',[435 95 465 125]);
add_block('simulink/Continuous/Integrator', [[m '/CC Method'] '/Integrator2'], 'Position',[435 170 465 200]);
add_line([m '/CC Method'], 'Error/1', 'Abs/1', 'autorouting','on');
add_line([m '/CC Method'], 'Clock/1', 'Product/1', 'autorouting','on');
add_line([m '/CC Method'], 'Abs/1', 'Product/2', 'autorouting','on');
add_line([m '/CC Method'], 'Product/1', 'Integrator/1', 'autorouting','on');
add_line([m '/CC Method'], 'Abs/1', 'Integrator1/1', 'autorouting','on');
add_line([m '/CC Method'], 'Error/1', 'Square/1', 'autorouting','on');
add_line([m '/CC Method'], 'Square/1', 'Integrator2/1', 'autorouting','on');
add_block('simulink/Sinks/Out1', [[m '/CC Method'] '/Out1'], 'Position',[675 38 705 52]);
add_block('simulink/Sinks/Out1', [[m '/CC Method'] '/Out2'], 'Position',[675 103 705 117]);
add_block('simulink/Sinks/Out1', [[m '/CC Method'] '/Out3'], 'Position',[675 178 705 192]);
add_block('simulink/Sinks/Out1', [[m '/CC Method'] '/Out4'], 'Position',[675 253 705 267]);
add_line([m '/CC Method'], 'In1/1', 'Error/1', 'autorouting','on');
add_line([m '/CC Method'], 'Error/1', 'PI Controller/1', 'autorouting','on');
add_line([m '/CC Method'], 'PI Controller/1', 'Sum/1', 'autorouting','on');
add_line([m '/CC Method'], 'Step/1', 'Sum/2', 'autorouting','on');
add_line([m '/CC Method'], 'Sum/1', 'Transfer Fcn/1', 'autorouting','on');
add_line([m '/CC Method'], 'Transfer Fcn/1', 'Transport Delay/1', 'autorouting','on');
add_line([m '/CC Method'], 'Transport Delay/1', 'Out4/1', 'autorouting','on');
add_line([m '/CC Method'], 'Transport Delay/1', 'Error/2', 'autorouting','on');
add_line([m '/CC Method'], 'Integrator/1', 'Out1/1', 'autorouting','on');
add_line([m '/CC Method'], 'Integrator1/1', 'Out2/1', 'autorouting','on');
add_line([m '/CC Method'], 'Integrator2/1', 'Out3/1', 'autorouting','on');
add_line(m, 'Step/1', 'CC Method/1', 'autorouting','on');

% ----- ZN Method subsystem (Figure 10.2)
add_block('simulink/Ports & Subsystems/Subsystem', [m '/ZN Method'], 'Position',[200 290 300 430]);
Simulink.SubSystem.deleteContents([m '/ZN Method']);
add_block('simulink/Sources/In1', [[m '/ZN Method'] '/In1'], 'Position',[25 253 55 267]);
add_block('simulink/Math Operations/Sum', [[m '/ZN Method'] '/Error'], 'Position',[120 250 140 270]);
set_param([[m '/ZN Method'] '/Error'], 'Inputs','|+-');
add_block('simulink/Ports & Subsystems/Subsystem', [[m '/ZN Method'] '/PI Controller'], 'Position',[210 235 270 285]);
Simulink.SubSystem.deleteContents([[m '/ZN Method'] '/PI Controller']);
add_block('simulink/Sources/In1', [[[m '/ZN Method'] '/PI Controller'] '/In1'], 'Position',[35 43 65 57]);
add_block('simulink/Math Operations/Gain', [[[m '/ZN Method'] '/PI Controller'] '/Gain'], 'Position',[100 35 140 65]);
set_param([[[m '/ZN Method'] '/PI Controller'] '/Gain'], 'Gain','1.02');
add_block('simulink/Continuous/Transfer Fcn', [[[m '/ZN Method'] '/PI Controller'] '/Transfer Fcn'], 'Position',[190 30 270 70]);
set_param([[[m '/ZN Method'] '/PI Controller'] '/Transfer Fcn'], 'Numerator','[2.58 1]');
set_param([[[m '/ZN Method'] '/PI Controller'] '/Transfer Fcn'], 'Denominator','[2.58 0]');
add_block('simulink/Sinks/Out1', [[[m '/ZN Method'] '/PI Controller'] '/Out1'], 'Position',[325 43 355 57]);
add_line([[m '/ZN Method'] '/PI Controller'], 'In1/1', 'Gain/1', 'autorouting','on');
add_line([[m '/ZN Method'] '/PI Controller'], 'Gain/1', 'Transfer Fcn/1', 'autorouting','on');
add_line([[m '/ZN Method'] '/PI Controller'], 'Transfer Fcn/1', 'Out1/1', 'autorouting','on');
add_block('simulink/Math Operations/Sum', [[m '/ZN Method'] '/Sum'], 'Position',[340 250 360 270]);
set_param([[m '/ZN Method'] '/Sum'], 'Inputs','|++');
add_block('simulink/Sources/Step', [[m '/ZN Method'] '/Step'], 'Position',[285 315 315 345]);
set_param([[m '/ZN Method'] '/Step'], 'Time','0');
add_block('simulink/Continuous/Transfer Fcn', [[m '/ZN Method'] '/Transfer Fcn'], 'Position',[400 240 480 280]);
set_param([[m '/ZN Method'] '/Transfer Fcn'], 'Numerator','[1]');
set_param([[m '/ZN Method'] '/Transfer Fcn'], 'Denominator','[1 1]');
add_block('simulink/Continuous/Transport Delay', [[m '/ZN Method'] '/Transport Delay'], 'Position',[540 240 580 280]);
set_param([[m '/ZN Method'] '/Transport Delay'], 'DelayTime','1');
add_block('simulink/Sources/Clock', [[m '/ZN Method'] '/Clock'], 'Position',[230 20 250 40]);
add_block('simulink/Math Operations/Abs', [[m '/ZN Method'] '/Abs'], 'Position',[185 75 215 105]);
add_block('simulink/Math Operations/Product', [[m '/ZN Method'] '/Product'], 'Position',[285 29 315 61]);
add_block('simulink/Math Operations/Math Function', [[m '/ZN Method'] '/Square'], 'Position',[355 170 385 200]);
set_param([[m '/ZN Method'] '/Square'], 'Operator','square');
add_block('simulink/Continuous/Integrator', [[m '/ZN Method'] '/Integrator'], 'Position',[435 30 465 60]);
add_block('simulink/Continuous/Integrator', [[m '/ZN Method'] '/Integrator1'], 'Position',[435 95 465 125]);
add_block('simulink/Continuous/Integrator', [[m '/ZN Method'] '/Integrator2'], 'Position',[435 170 465 200]);
add_line([m '/ZN Method'], 'Error/1', 'Abs/1', 'autorouting','on');
add_line([m '/ZN Method'], 'Clock/1', 'Product/1', 'autorouting','on');
add_line([m '/ZN Method'], 'Abs/1', 'Product/2', 'autorouting','on');
add_line([m '/ZN Method'], 'Product/1', 'Integrator/1', 'autorouting','on');
add_line([m '/ZN Method'], 'Abs/1', 'Integrator1/1', 'autorouting','on');
add_line([m '/ZN Method'], 'Error/1', 'Square/1', 'autorouting','on');
add_line([m '/ZN Method'], 'Square/1', 'Integrator2/1', 'autorouting','on');
add_block('simulink/Sinks/Out1', [[m '/ZN Method'] '/Out1'], 'Position',[675 38 705 52]);
add_block('simulink/Sinks/Out1', [[m '/ZN Method'] '/Out2'], 'Position',[675 103 705 117]);
add_block('simulink/Sinks/Out1', [[m '/ZN Method'] '/Out3'], 'Position',[675 178 705 192]);
add_block('simulink/Sinks/Out1', [[m '/ZN Method'] '/Out4'], 'Position',[675 253 705 267]);
add_line([m '/ZN Method'], 'In1/1', 'Error/1', 'autorouting','on');
add_line([m '/ZN Method'], 'Error/1', 'PI Controller/1', 'autorouting','on');
add_line([m '/ZN Method'], 'PI Controller/1', 'Sum/1', 'autorouting','on');
add_line([m '/ZN Method'], 'Step/1', 'Sum/2', 'autorouting','on');
add_line([m '/ZN Method'], 'Sum/1', 'Transfer Fcn/1', 'autorouting','on');
add_line([m '/ZN Method'], 'Transfer Fcn/1', 'Transport Delay/1', 'autorouting','on');
add_line([m '/ZN Method'], 'Transport Delay/1', 'Out4/1', 'autorouting','on');
add_line([m '/ZN Method'], 'Transport Delay/1', 'Error/2', 'autorouting','on');
add_line([m '/ZN Method'], 'Integrator/1', 'Out1/1', 'autorouting','on');
add_line([m '/ZN Method'], 'Integrator1/1', 'Out2/1', 'autorouting','on');
add_line([m '/ZN Method'], 'Integrator2/1', 'Out3/1', 'autorouting','on');
add_line(m, 'Step/1', 'ZN Method/1', 'autorouting','on');

% ----- displays and scope (Figure 10.1)
add_block('simulink/Sinks/Display', [m '/ITAE Value'], 'Position',[425 45 515 75]);
add_line(m, 'CC Method/1', 'ITAE Value/1', 'autorouting','on');
add_block('simulink/Sinks/Display', [m '/IAE Value'], 'Position',[425 100 515 130]);
add_line(m, 'CC Method/2', 'IAE Value/1', 'autorouting','on');
add_block('simulink/Sinks/Display', [m '/ISE  Value'], 'Position',[425 155 515 185]);
add_line(m, 'CC Method/3', 'ISE  Value/1', 'autorouting','on');
add_block('simulink/Sinks/Display', [m '/ITAE Value1'], 'Position',[425 285 515 315]);
add_line(m, 'ZN Method/1', 'ITAE Value1/1', 'autorouting','on');
add_block('simulink/Sinks/Display', [m '/IAE Value1'], 'Position',[425 340 515 370]);
add_line(m, 'ZN Method/2', 'IAE Value1/1', 'autorouting','on');
add_block('simulink/Sinks/Display', [m '/ISE  Value1'], 'Position',[425 395 515 425]);
add_line(m, 'ZN Method/3', 'ISE  Value1/1', 'autorouting','on');
add_block('simulink/Sinks/Scope', [m '/Scope'], 'Position',[640 210 680 270]);
set_param([m '/Scope'], 'NumInputPorts','2');
add_line(m, 'CC Method/4', 'Scope/1', 'autorouting','on');
add_line(m, 'ZN Method/4', 'Scope/2', 'autorouting','on');

set_param(m,'StopTime','15','MaxStep','0.01');
try
    cfg = get_param([m '/Scope'],'ScopeConfiguration');
    cfg.AxesScaling = 'Auto';
catch
end
open_system([m '/Scope']);
sim(m);
save_system(m);
