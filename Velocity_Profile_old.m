b = 44.84;
Tau_0 = 4*110000*9.81/(0.3796*230*44.84*pi);
r_tip = 0; % vortex centre -> wing tip (m)
r_wing_root = 44.84/2; % Tip to root distance
%r_root = r_tip + (44.84-5.64)/2; % vortex centre -> wing root
r_c = 0.673; %Core radius of vortex
r_wing  = 0 : 0.01 : r_wing_root;
r = r_wing + r_tip; % Distance from vortex center
w = (Tau_0./(2*pi*r)).*(1-exp(-r.^2/r_c^2)); %Vertical velocity profile 
w(r==0) = 0.01;
w(r<0) = (Tau_0./(2*pi*r(r<0))).*(1-exp(-r(r<0).^2/r_c^2));
%For the case the vortex is within the wing
c_root = 9.4;
c_mid = 5.73;
r_wing_mid = 44.84/2 - 9.06;
c_tip = 2.75;
c(r_wing<=r_wing_mid) = c_tip + (c_mid - c_tip)/r_wing_mid*r_wing(r_wing<=r_wing_mid);  %Chord along wing
% c(r_wing>r_wing_mid) = 0.4279*r_wing(r_wing>r_wing_mid) +1.0135;
c(r_wing>r_wing_mid) = 0.5881*r_wing(r_wing>r_wing_mid) -2.1276;
c(r_wing>b/2-5.64/2) = c(r_wing==b/2-5.64/2);
% m = (c_root - c_mid)/(9.06-5.64/2) b = c_mid - m*r_wing_mid
%eq_w = trapz(r_wing, c.*w)/(trapz(r_wing,c))/2
%trapz(r_wing,c)/r_wing_root %gives 10.3% error

%using MAC = 2/S * integral from 0 to b/2(c^2)
%MAC = (2/260) * trapz(r_wing,c.^2) %gives 6.0 % error


%F = 1/2*real(sqrt(r_wing_root^2-(r_wing-r_wing_root).^2));
ZMP = sum(r_wing.*c.^2.*w) / sum(c.^2.*w);
hold off;
yyaxis left;
plot(r_wing,w);
ylabel('w (m/s)')
hold on;
yyaxis right;
plot(r_wing,c);
xlabel('distance to vortex centre (m)');
ylabel('chord (m)');

xlim([0 b/2]);
% w_eq = -sum(c.*w)/(sum(c));

    