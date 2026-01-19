function [R] = rotation_Z_etu(a)
%  ROTATION_Z retourne la matrice de rotation 3D
% correspondant à une rotation d'angle 'angle' autour de x 
%  R = rotation_Z(angle)
R = eye(3);
R = [cos(a), -sin(a), 0;
         sin(a),  cos(a), 0;
         0,        0,      1];
end
