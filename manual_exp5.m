% manual_exp5.m  -  Experiment 5, Figure 5.1: analog proportional controller
% Run by typing:  manual_exp5
% Needs: MATLAB, Simulink and Simscape
load_system('simulink');
load_system('fl_lib');
load_system('nesl_utility');
SOLV = 'nesl_utility/Solver Configuration';
PSS  = 'nesl_utility/PS-Simulink Converter';
if getSimulinkBlockHandle(SOLV) == -1, SOLV = sprintf('nesl_utility/Solver\nConfiguration'); end
if getSimulinkBlockHandle(PSS)  == -1, PSS  = sprintf('nesl_utility/PS-Simulink\nConverter'); end

m = 'Exp5_P';
if bdIsLoaded(m), close_system(m,0); end
new_system(m); open_system(m);

add_block('fl_lib/Electrical/Electrical Sources/DC Voltage Source', [m '/Vo'], 'Position',[105 90 135 130]);
set_param([m '/Vo'], 'v0','5');
add_block('fl_lib/Electrical/Electrical Elements/Resistor', [m '/Ro'], 'Position',[180 45 220 75]);
set_param([m '/Ro'], 'R','10000');
add_block('fl_lib/Electrical/Electrical Elements/Electrical Reference', [m '/GND1'], 'Position',[105 150 135 180]);
add_block('fl_lib/Electrical/Electrical Sources/DC Voltage Source', [m '/Ve'], 'Position',[165 240 195 280]);
set_param([m '/Ve'], 'v0','1');
add_block('fl_lib/Electrical/Electrical Elements/Resistor', [m '/R1'], 'Position',[210 195 250 225]);
set_param([m '/R1'], 'R','2000');
add_block('fl_lib/Electrical/Electrical Elements/Resistor', [m '/R2'], 'Position',[310 105 350 135]);
set_param([m '/R2'], 'R','10000');
add_block('fl_lib/Electrical/Electrical Elements/Op-Amp', [m '/U1'], 'Position',[310 212 350 248]);
try, set_param([m '/U1'],'BlockRotation',180); catch, end
try, set_param([m '/U1'],'BlockMirror','on'); catch, end
add_block('fl_lib/Electrical/Electrical Elements/Electrical Reference', [m '/GND'], 'Position',[315 365 345 395]);
add_block('fl_lib/Electrical/Electrical Elements/Resistor', [m '/R3'], 'Position',[400 200 440 230]);
set_param([m '/R3'], 'R','1000');
add_block('fl_lib/Electrical/Electrical Elements/Resistor', [m '/R4'], 'Position',[510 95 550 125]);
set_param([m '/R4'], 'R','1000');
add_block('fl_lib/Electrical/Electrical Elements/Op-Amp', [m '/U2'], 'Position',[510 212 550 248]);
try, set_param([m '/U2'],'BlockRotation',180); catch, end
try, set_param([m '/U2'],'BlockMirror','on'); catch, end
add_block('fl_lib/Electrical/Electrical Sensors/Voltage Sensor', [m '/Vout Sensor'], 'Position',[640 240 680 280]);
add_block(PSS, [m '/PS2'], 'Position',[722 292 738 308]);
add_block('simulink/Discontinuities/Saturation', [m '/Saturation'], 'Position',[765 225 795 255]);
set_param([m '/Saturation'], 'UpperLimit','10');
set_param([m '/Saturation'], 'LowerLimit','0');
add_block('simulink/Sinks/Scope', [m '/Scope'], 'Position',[840 150 880 210]);
set_param([m '/Scope'], 'NumInputPorts','2');
add_line(m, 'U1/RConn 1', 'R3/LConn 1', 'autorouting','on');
add_line(m, 'R3/RConn 1', 'U2/LConn 2', 'autorouting','on');
add_line(m, 'R4/LConn 1', 'U2/LConn 2', 'autorouting','on');
add_line(m, 'R4/RConn 1', 'U2/RConn 1', 'autorouting','on');
add_line(m, 'U2/LConn 1', 'GND/LConn 1', 'autorouting','on');
add_line(m, 'Vout Sensor/LConn 1', 'U2/RConn 1', 'autorouting','on');
add_line(m, 'Vout Sensor/RConn 2', 'GND/LConn 1', 'autorouting','on');
add_line(m, 'Vout Sensor/RConn 1', 'PS2/LConn 1', 'autorouting','on');
add_line(m, 'PS2/1', 'Saturation/1', 'autorouting','on');
add_line(m, 'Saturation/1', 'Scope/2', 'autorouting','on');
add_block('fl_lib/Electrical/Electrical Sensors/Voltage Sensor', [m '/Ve Sensor'], 'Position',[70 240 110 280]);
add_block(PSS, [m '/PS1'], 'Position',[142 32 158 48]);
add_block(SOLV, [m '/Solver'], 'Position',[197 334 243 366]);
add_line(m, 'U1/LConn 1', 'GND/LConn 1', 'autorouting','on');
add_line(m, 'Ve/RConn 1', 'GND/LConn 1', 'autorouting','on');
add_line(m, 'Ve Sensor/LConn 1', 'Ve/LConn 1', 'autorouting','on');
add_line(m, 'Ve Sensor/RConn 2', 'GND/LConn 1', 'autorouting','on');
add_line(m, 'Solver/RConn 1', 'GND/LConn 1', 'autorouting','on');
add_line(m, 'Ve Sensor/RConn 1', 'PS1/LConn 1', 'autorouting','on');
add_line(m, 'PS1/1', 'Scope/1', 'autorouting','on');
add_line(m, 'Vo/LConn 1', 'Ro/LConn 1', 'autorouting','on');
add_line(m, 'Vo/RConn 1', 'GND1/LConn 1', 'autorouting','on');
add_line(m, 'Ro/RConn 1', 'U1/LConn 2', 'autorouting','on');
add_line(m, 'Ve/LConn 1', 'R1/LConn 1', 'autorouting','on');
add_line(m, 'R1/RConn 1', 'U1/LConn 2', 'autorouting','on');
add_line(m, 'R2/LConn 1', 'U1/LConn 2', 'autorouting','on');
add_line(m, 'R2/RConn 1', 'U1/RConn 1', 'autorouting','on');

set_param(m,'StopTime','10','Solver','ode23t');
try
    cfg = get_param([m '/Scope'],'ScopeConfiguration');
    cfg.AxesScaling = 'Auto';
catch
end
open_system([m '/Scope']);
sim(m);
save_system(m);
