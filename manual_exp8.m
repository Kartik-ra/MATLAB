% manual_exp8.m  -  Experiment 8: P, PI and PID controller response
% Run by typing:  manual_exp8
% Needs: MATLAB, Simulink
load_system('simulink');

m = 'Exp8_P_PI_PID';
if bdIsLoaded(m), close_system(m,0); end
new_system(m); open_system(m);

% error pattern of the manual: 0 -> 1 (1 s), hold till 3 s, back to 0 at 5 s
Scenario = Simulink.SimulationData.Dataset;
ts = timeseries([0;1;1;0;0], [0;1;3;5;6]);  ts.Name = 'Signal 1';
Scenario = Scenario.addElement(ts, 'Signal 1');
save('exp8_error.mat','Scenario');

add_block('simulink/Sources/Signal Editor', [m '/Signal Editor'], 'Position',[45 83 115 117]);
set_param([m '/Signal Editor'], 'FileName','exp8_error.mat');
set_param([m '/Signal Editor'], 'ActiveScenario','Scenario');
set_param([m '/Signal Editor'], 'Interpolate','on', 'OutputAfterFinalValue','Setting to zero');

% ----- PID subsystem (Figure 8.1)
add_block('simulink/Ports & Subsystems/Subsystem', [m '/PID'], 'Position',[230 75 290 125]);
Simulink.SubSystem.deleteContents([m '/PID']);
add_block('simulink/Sources/In1', [[m '/PID'] '/In1'], 'Position',[35 223 65 237]);
add_block('simulink/Sources/Constant', [[m '/PID'] '/Kp'], 'Position',[85 25 115 55]);
set_param([[m '/PID'] '/Kp'], 'Value','5');
add_block('simulink/Math Operations/Product', [[m '/PID'] '/X1'], 'Position',[165 39 195 71]);
add_block('simulink/Continuous/Integrator', [[m '/PID'] '/Integrator'], 'Position',[165 105 195 135]);
add_block('simulink/Sources/Constant', [[m '/PID'] '/Ki'], 'Position',[135 175 165 205]);
set_param([[m '/PID'] '/Ki'], 'Value','0.7');
add_block('simulink/Math Operations/Product', [[m '/PID'] '/X2'], 'Position',[245 114 275 146]);
add_block('simulink/Sources/Constant', [[m '/PID'] '/Kp2'], 'Position',[245 175 275 205]);
set_param([[m '/PID'] '/Kp2'], 'Value','5');
add_block('simulink/Math Operations/Product', [[m '/PID'] '/X3'], 'Position',[325 124 355 156]);
add_block('simulink/Continuous/Derivative', [[m '/PID'] '/Derivative'], 'Position',[165 215 195 245]);
add_block('simulink/Sources/Constant', [[m '/PID'] '/Kd'], 'Position',[165 295 195 325]);
set_param([[m '/PID'] '/Kd'], 'Value','0.5');
add_block('simulink/Math Operations/Product', [[m '/PID'] '/X4'], 'Position',[255 229 285 261]);
add_block('simulink/Sources/Constant', [[m '/PID'] '/Kp3'], 'Position',[255 295 285 325]);
set_param([[m '/PID'] '/Kp3'], 'Value','5');
add_block('simulink/Math Operations/Product', [[m '/PID'] '/X5'], 'Position',[335 244 365 276]);
add_block('simulink/Math Operations/Sum', [[m '/PID'] '/Add1'], 'Position',[425 65 455 115]);
set_param([[m '/PID'] '/Add1'], 'IconShape','rectangular');
set_param([[m '/PID'] '/Add1'], 'Inputs','++');
add_block('simulink/Math Operations/Sum', [[m '/PID'] '/Add2'], 'Position',[505 135 535 185]);
set_param([[m '/PID'] '/Add2'], 'IconShape','rectangular');
set_param([[m '/PID'] '/Add2'], 'Inputs','++');
add_block('simulink/Sources/Constant', [[m '/PID'] '/P0'], 'Position',[465 235 495 265]);
set_param([[m '/PID'] '/P0'], 'Value','20');
add_block('simulink/Math Operations/Sum', [[m '/PID'] '/Add3'], 'Position',[575 195 605 245]);
set_param([[m '/PID'] '/Add3'], 'IconShape','rectangular');
set_param([[m '/PID'] '/Add3'], 'Inputs','++');
add_block('simulink/Sinks/Out1', [[m '/PID'] '/Out1'], 'Position',[665 213 695 227]);
add_line([m '/PID'], 'Kp/1', 'X1/1', 'autorouting','on');
add_line([m '/PID'], 'In1/1', 'X1/2', 'autorouting','on');
add_line([m '/PID'], 'In1/1', 'Integrator/1', 'autorouting','on');
add_line([m '/PID'], 'Integrator/1', 'X2/1', 'autorouting','on');
add_line([m '/PID'], 'Ki/1', 'X2/2', 'autorouting','on');
add_line([m '/PID'], 'X2/1', 'X3/1', 'autorouting','on');
add_line([m '/PID'], 'Kp2/1', 'X3/2', 'autorouting','on');
add_line([m '/PID'], 'In1/1', 'Derivative/1', 'autorouting','on');
add_line([m '/PID'], 'Derivative/1', 'X4/1', 'autorouting','on');
add_line([m '/PID'], 'Kd/1', 'X4/2', 'autorouting','on');
add_line([m '/PID'], 'X4/1', 'X5/1', 'autorouting','on');
add_line([m '/PID'], 'Kp3/1', 'X5/2', 'autorouting','on');
add_line([m '/PID'], 'X1/1', 'Add1/1', 'autorouting','on');
add_line([m '/PID'], 'X3/1', 'Add1/2', 'autorouting','on');
add_line([m '/PID'], 'Add1/1', 'Add2/1', 'autorouting','on');
add_line([m '/PID'], 'X5/1', 'Add2/2', 'autorouting','on');
add_line([m '/PID'], 'Add2/1', 'Add3/1', 'autorouting','on');
add_line([m '/PID'], 'P0/1', 'Add3/2', 'autorouting','on');
add_line([m '/PID'], 'Add3/1', 'Out1/1', 'autorouting','on');

% ----- PI subsystem (Figure 8.2)
add_block('simulink/Ports & Subsystems/Subsystem', [m '/PI'], 'Position',[230 175 290 225]);
Simulink.SubSystem.deleteContents([m '/PI']);
add_block('simulink/Sources/In1', [[m '/PI'] '/In1'], 'Position',[35 113 65 127]);
add_block('simulink/Sources/Constant', [[m '/PI'] '/Kp'], 'Position',[85 25 115 55]);
set_param([[m '/PI'] '/Kp'], 'Value','5');
add_block('simulink/Math Operations/Product', [[m '/PI'] '/X1'], 'Position',[175 39 205 71]);
add_block('simulink/Continuous/Integrator', [[m '/PI'] '/Integrator'], 'Position',[145 105 175 135]);
add_block('simulink/Sources/Constant', [[m '/PI'] '/Ki'], 'Position',[125 195 155 225]);
set_param([[m '/PI'] '/Ki'], 'Value','0.7');
add_block('simulink/Math Operations/Product', [[m '/PI'] '/X2'], 'Position',[245 134 275 166]);
add_block('simulink/Sources/Constant', [[m '/PI'] '/Kp2'], 'Position',[245 205 275 235]);
set_param([[m '/PI'] '/Kp2'], 'Value','5');
add_block('simulink/Math Operations/Product', [[m '/PI'] '/X3'], 'Position',[325 149 355 181]);
add_block('simulink/Math Operations/Sum', [[m '/PI'] '/Add1'], 'Position',[415 65 445 115]);
set_param([[m '/PI'] '/Add1'], 'IconShape','rectangular');
set_param([[m '/PI'] '/Add1'], 'Inputs','++');
add_block('simulink/Sources/Constant', [[m '/PI'] '/P0'], 'Position',[415 215 445 245]);
set_param([[m '/PI'] '/P0'], 'Value','20');
add_block('simulink/Math Operations/Sum', [[m '/PI'] '/Add2'], 'Position',[505 145 535 195]);
set_param([[m '/PI'] '/Add2'], 'IconShape','rectangular');
set_param([[m '/PI'] '/Add2'], 'Inputs','++');
add_block('simulink/Sinks/Out1', [[m '/PI'] '/Out1'], 'Position',[595 163 625 177]);
add_line([m '/PI'], 'Kp/1', 'X1/1', 'autorouting','on');
add_line([m '/PI'], 'In1/1', 'X1/2', 'autorouting','on');
add_line([m '/PI'], 'In1/1', 'Integrator/1', 'autorouting','on');
add_line([m '/PI'], 'Integrator/1', 'X2/1', 'autorouting','on');
add_line([m '/PI'], 'Ki/1', 'X2/2', 'autorouting','on');
add_line([m '/PI'], 'X2/1', 'X3/1', 'autorouting','on');
add_line([m '/PI'], 'Kp2/1', 'X3/2', 'autorouting','on');
add_line([m '/PI'], 'X1/1', 'Add1/1', 'autorouting','on');
add_line([m '/PI'], 'X3/1', 'Add1/2', 'autorouting','on');
add_line([m '/PI'], 'Add1/1', 'Add2/1', 'autorouting','on');
add_line([m '/PI'], 'P0/1', 'Add2/2', 'autorouting','on');
add_line([m '/PI'], 'Add2/1', 'Out1/1', 'autorouting','on');

% ----- P subsystem (Figure 8.3)
add_block('simulink/Ports & Subsystems/Subsystem', [m '/P'], 'Position',[230 275 290 325]);
Simulink.SubSystem.deleteContents([m '/P']);
add_block('simulink/Sources/Constant', [[m '/P'] '/Kp'], 'Position',[45 35 75 65]);
set_param([[m '/P'] '/Kp'], 'Value','5');
add_block('simulink/Sources/In1', [[m '/P'] '/In1'], 'Position',[45 123 75 137]);
add_block('simulink/Math Operations/Product', [[m '/P'] '/X1'], 'Position',[145 49 175 81]);
add_block('simulink/Sources/Constant', [[m '/P'] '/P0'], 'Position',[205 155 235 185]);
set_param([[m '/P'] '/P0'], 'Value','20');
add_block('simulink/Math Operations/Sum', [[m '/P'] '/Add'], 'Position',[295 75 325 125]);
set_param([[m '/P'] '/Add'], 'IconShape','rectangular');
set_param([[m '/P'] '/Add'], 'Inputs','++');
add_block('simulink/Sinks/Out1', [[m '/P'] '/Out1'], 'Position',[395 93 425 107]);
add_line([m '/P'], 'Kp/1', 'X1/1', 'autorouting','on');
add_line([m '/P'], 'In1/1', 'X1/2', 'autorouting','on');
add_line([m '/P'], 'X1/1', 'Add/1', 'autorouting','on');
add_line([m '/P'], 'P0/1', 'Add/2', 'autorouting','on');
add_line([m '/P'], 'Add/1', 'Out1/1', 'autorouting','on');

% ----- comparison diagram (Figure 8.4)
add_block('simulink/Sinks/Scope', [m '/Scope'], 'Position',[430 100 470 300]);
set_param([m '/Scope'], 'NumInputPorts','3');
add_line(m, 'Signal Editor/1', 'PID/1', 'autorouting','on');
add_line(m, 'Signal Editor/1', 'PI/1', 'autorouting','on');
add_line(m, 'Signal Editor/1', 'P/1', 'autorouting','on');
add_line(m, 'PID/1', 'Scope/1', 'autorouting','on');
add_line(m, 'PI/1', 'Scope/2', 'autorouting','on');
add_line(m, 'P/1', 'Scope/3', 'autorouting','on');

set_param(m,'StopTime','6','MaxStep','0.01');
try
    cfg = get_param([m '/Scope'],'ScopeConfiguration');
    cfg.AxesScaling = 'Auto';
catch
end
open_system([m '/Scope']);
sim(m);
save_system(m);
