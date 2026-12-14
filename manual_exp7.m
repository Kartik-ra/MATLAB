% manual_exp7.m  -  Experiment 7, Figure 7.1: RTD signal conditioning
% Run by typing:  manual_exp7
% Needs: MATLAB, Simulink and Simscape
load_system('simulink');
load_system('fl_lib');
load_system('nesl_utility');
SOLV = 'nesl_utility/Solver Configuration';
PSS  = 'nesl_utility/PS-Simulink Converter';
if getSimulinkBlockHandle(SOLV) == -1, SOLV = sprintf('nesl_utility/Solver\nConfiguration'); end
if getSimulinkBlockHandle(PSS)  == -1, PSS  = sprintf('nesl_utility/PS-Simulink\nConverter'); end

m = 'Exp7_RTD';
if bdIsLoaded(m), close_system(m,0); end
new_system(m); open_system(m);

add_block('fl_lib/Electrical/Electrical Sources/DC Voltage Source', [m '/V5'], 'Position',[45 180 75 220]);
set_param([m '/V5'], 'v0','5');
add_block('fl_lib/Electrical/Electrical Elements/Resistor', [m '/Ra'], 'Position',[120 105 160 135]);
try, set_param([m '/Ra'],'BlockRotation',90); catch, end
set_param([m '/Ra'], 'R','110');
add_block('fl_lib/Electrical/Electrical Elements/Resistor', [m '/Rb'], 'Position',[120 265 160 295]);
try, set_param([m '/Rb'],'BlockRotation',90); catch, end
set_param([m '/Rb'], 'R','110');
add_block('fl_lib/Electrical/Electrical Elements/Resistor', [m '/Rc'], 'Position',[220 105 260 135]);
try, set_param([m '/Rc'],'BlockRotation',90); catch, end
set_param([m '/Rc'], 'R','110');
add_block('fl_lib/Electrical/Electrical Elements/Resistor', [m '/RTD'], 'Position',[220 265 260 295]);
try, set_param([m '/RTD'],'BlockRotation',90); catch, end
set_param([m '/RTD'], 'R','128');
add_block('fl_lib/Electrical/Electrical Elements/Electrical Reference', [m '/GND1'], 'Position',[145 365 175 395]);
add_block('fl_lib/Electrical/Electrical Elements/Op-Amp', [m '/Buffer1'], 'Position',[340 112 380 148]);
try, set_param([m '/Buffer1'],'BlockRotation',180); catch, end
try, set_param([m '/Buffer1'],'BlockMirror','on'); catch, end
add_block('fl_lib/Electrical/Electrical Elements/Op-Amp', [m '/Buffer2'], 'Position',[340 242 380 278]);
try, set_param([m '/Buffer2'],'BlockRotation',180); catch, end
try, set_param([m '/Buffer2'],'BlockMirror','on'); catch, end
add_block('fl_lib/Electrical/Electrical Elements/Resistor', [m '/Ri1'], 'Position',[440 95 480 125]);
set_param([m '/Ri1'], 'R','1000');
add_block('fl_lib/Electrical/Electrical Elements/Resistor', [m '/Rf'], 'Position',[540 95 580 125]);
set_param([m '/Rf'], 'R','25000');
add_block('fl_lib/Electrical/Electrical Elements/Resistor', [m '/Ri2'], 'Position',[440 225 480 255]);
set_param([m '/Ri2'], 'R','1000');
add_block('fl_lib/Electrical/Electrical Elements/Op-Amp', [m '/DiffAmp'], 'Position',[520 182 560 218]);
try, set_param([m '/DiffAmp'],'BlockRotation',180); catch, end
try, set_param([m '/DiffAmp'],'BlockMirror','on'); catch, end
add_block('fl_lib/Electrical/Electrical Elements/Resistor', [m '/Rg'], 'Position',[470 305 510 335]);
try, set_param([m '/Rg'],'BlockRotation',90); catch, end
set_param([m '/Rg'], 'R','25000');
add_block('fl_lib/Electrical/Electrical Sensors/Voltage Sensor', [m '/Vout Sensor'], 'Position',[630 230 670 270]);
add_block('fl_lib/Electrical/Electrical Elements/Electrical Reference', [m '/GND2'], 'Position',[515 405 545 435]);
add_block(SOLV, [m '/Solver'], 'Position',[367 374 413 406]);
add_block(PSS, [m '/PS'], 'Position',[712 262 728 278]);
add_block('simulink/Discontinuities/Saturation', [m '/Saturation'], 'Position',[755 255 785 285]);
set_param([m '/Saturation'], 'UpperLimit','12');
set_param([m '/Saturation'], 'LowerLimit','-12');
add_block('simulink/Sinks/Display', [m '/Display'], 'Position',[825 255 915 285]);
add_line(m, 'V5/LConn 1', 'Ra/LConn 1', 'autorouting','on');
add_line(m, 'V5/LConn 1', 'Rc/LConn 1', 'autorouting','on');
add_line(m, 'Ra/RConn 1', 'Rb/LConn 1', 'autorouting','on');
add_line(m, 'Rc/RConn 1', 'RTD/LConn 1', 'autorouting','on');
add_line(m, 'V5/RConn 1', 'GND1/LConn 1', 'autorouting','on');
add_line(m, 'Rb/RConn 1', 'GND1/LConn 1', 'autorouting','on');
add_line(m, 'RTD/RConn 1', 'GND1/LConn 1', 'autorouting','on');
add_line(m, 'Ra/RConn 1', 'Buffer1/LConn 1', 'autorouting','on');
add_line(m, 'Rc/RConn 1', 'Buffer2/LConn 1', 'autorouting','on');
add_line(m, 'Buffer1/LConn 2', 'Buffer1/RConn 1', 'autorouting','on');
add_line(m, 'Buffer2/LConn 2', 'Buffer2/RConn 1', 'autorouting','on');
add_line(m, 'Buffer1/RConn 1', 'Ri1/LConn 1', 'autorouting','on');
add_line(m, 'Buffer2/RConn 1', 'Ri2/LConn 1', 'autorouting','on');
add_line(m, 'Ri1/RConn 1', 'DiffAmp/LConn 2', 'autorouting','on');
add_line(m, 'Rf/LConn 1', 'DiffAmp/LConn 2', 'autorouting','on');
add_line(m, 'Rf/RConn 1', 'DiffAmp/RConn 1', 'autorouting','on');
add_line(m, 'Ri2/RConn 1', 'DiffAmp/LConn 1', 'autorouting','on');
add_line(m, 'Rg/LConn 1', 'DiffAmp/LConn 1', 'autorouting','on');
add_line(m, 'Rg/RConn 1', 'GND2/LConn 1', 'autorouting','on');
add_line(m, 'Vout Sensor/LConn 1', 'DiffAmp/RConn 1', 'autorouting','on');
add_line(m, 'Vout Sensor/RConn 2', 'GND2/LConn 1', 'autorouting','on');
add_line(m, 'Solver/RConn 1', 'GND2/LConn 1', 'autorouting','on');
add_line(m, 'Vout Sensor/RConn 1', 'PS/LConn 1', 'autorouting','on');
add_line(m, 'PS/1', 'Saturation/1', 'autorouting','on');
add_line(m, 'Saturation/1', 'Display/1', 'autorouting','on');

set_param(m,'StopTime','1','Solver','ode23t');
sim(m);
save_system(m);
