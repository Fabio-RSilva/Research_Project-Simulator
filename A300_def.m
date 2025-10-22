%Our airplane A300
% Init speed = 0.78 (Mach) * 296 (m/s) = 231 m/s
%Init alt = 10600 m = 35 000 ft
clear
load init_state
%Geometry and mass
L = 6.6;
S = 260;
M = 1.1e5;
MTOW = 1.6e5;

%Inertia
A = 5.55e6;
B = 9.72e6;
C = 14.51e6;
E = -3.3e4;
I = [A 0 E; 0 B 0; E 0 C ];

%Alpha    coefficients
alpha0 = -0.035;
alpha_max = 0.244;
%Cz coefficients
Cz_alpha = 5;
Cz_delta_m = 0.44;
Cz_q = 0;
%Cy coefficients
Cy_Beta = -1.5;
Cy_delta_n = 0.273;

%Cx coefficients
Cx_0 = 0.0175;
k = 0.055;

%Cm coefficients
Cm_alpha = -1;
Cm_q = -12;
Cm_delta_m = -1.46;
Cm_0 = -0.1;

%Cn coefficients
Cn_Beta = 1.75;
Cn_r = -7.5;
Cn_p = 0.447;
Cn_delta_l = -0.125;
Cn_delta_n = -1;

%Cl coefficients
Cl_Beta = -1.3;
Cl_r = 2.9;
Cl_p = -14.42;
Cl_delta_l = -0.33;
Cl_delta_n = 0.25;

%Thrust definition
F_0 = 120000;
Thrust= Simulink.LookupTable;
Thrust.Breakpoints(1).Value = [0 0.06 1];
Thrust.Table.Value = [0 0 F_0];
Thrust.StructTypeInfo.Name = 'Thrust';
