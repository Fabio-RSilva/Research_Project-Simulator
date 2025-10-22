r_wing_root = 44.84/2;
r = 0: 0.01 : r_wing_root;
%F = real(sqrt(10^2-(r-10).^2))/2; %elliptic distribution
F0 = 50000;
F = F_0*real(sqrt(r_wing_root^2-(r-r_wing_root).^2));
F = F*
%L = 1.1e5*9.81/2; %lift force
% for F_0 = 1e3:1e3:1e5
%    Tot_F = trapz(r,F);
%    if Tot_F > L
%        disp(F_0)
%        break
%    end 
% end
disp("F0 = ")
disp(F_0)
disp("Tot_F =")
disp(Tot_F)
disp("L =")
disp(L)
plot(r,F)
ZMP = sum(r .* F) / sum(F)
