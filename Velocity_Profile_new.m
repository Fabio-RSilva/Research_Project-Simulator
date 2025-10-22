DCM_be = [0.9981 0.00481 -0.0618;
          -0.0055 1 -0.01076;
          0.06171 0.01107 0.998];
q = 0.5*0.41*215^2;
y_f = 40;
u = 224;
w = 14.1;
%Some parameters definition
b = 44.84;
Tau_0 = 4*110000*9.81/(0.3796*230*44.84*pi);
Tau = 0.95*Tau_0;
S = 260;
r_c = 0.673; %Core radius of vortex
y_tip = y_f - 2*(b/2);

%distance to wing tip 
r_wing  = 0 : 0.1 : b;
r_wing_mid = b/2 - 9.06;
%distance to centre of vortex
r = r_wing + y_tip;
%Tangential velocity profile
w_ind = (Tau./(2*pi*r)).*(1-exp(-r.^2/r_c^2)); %Vertical velocity profile 
w_ind(r==0) = 0.01;
w_ind(r<0) = (Tau./(2*pi*r(r<0))).*(1-exp(-r(r<0).^2/r_c^2));
plot(r,w_ind)
%Definning these 3 because i-t makes me
alpha = zeros(size(w_ind));
alpha_total = zeros(size(w_ind));
alpha_ind = zeros(size(w_ind));

%Chaging from Earth to Body referential
for i = 1:length(w_ind)
    V_ind_e = [0 0 w_ind(i)]';
    V_ind_b = DCM_be*V_ind_e;
    u_ind_b = V_ind_b(1);
    w_ind_b = V_ind_b(3);
    alpha(i) = atan2(w,u);
    alpha_total(i) = atan2(w + w_ind_b, u_ind_b + u);
    alpha_ind(i) = alpha_total(i) - alpha(i);
end
%Chord profile
c_mid = 5.73;
c_tip = 2.75;
c = zeros(size(r_wing));
c(r_wing<=r_wing_mid) = c_tip + (c_mid - c_tip)/r_wing_mid*r_wing(r_wing<=r_wing_mid);  %Chord along wing
c(r_wing>r_wing_mid) = 0.5881*r_wing(r_wing>r_wing_mid) - 2.1276;
c(r_wing>b/2-5.64/2) = c(r_wing==b/2-5.64/2);
for i = 1 : 224
    c(225+i) = c(225-i);
end

plot(r_wing,c)
Cz_alpha = 5;
%Final calcs
ZMP = sum(r_wing.*c.*alpha_ind) / sum(c.*alpha_ind);
L_0 = q*S*Cz_alpha*alpha(1);
Delta_L_mag_left = trapz(r_wing(1,1:225),c(1,1:225).*alpha_ind(1,1:225))*q*Cz_alpha;
Delta_L_mag_right = trapz(r_wing(1,225:449),c(1,225:449).*alpha_ind(1,225:449))*q*Cz_alpha;
Delta_L_mag = Delta_L_mag_left + Delta_L_mag_right;
alpha_ind_eq = Delta_L_mag/(q*Cz_alpha*trapz(r_wing,c));
Delta_L_x = (L_0 + Delta_L_mag)*sin(alpha_ind_eq);
Delta_L_z = (L_0 + Delta_L_mag)*cos(alpha_ind_eq) - L_0;
Delta_F = [Delta_L_x; 0; -Delta_L_z];
Delta_M = [(b/2 - ZMP)*(Delta_L_mag_left - Delta_L_mag_right); (b/2 - ZMP)*Delta_L_x; 0]
