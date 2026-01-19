function THf = mod_geo_dir_etu(modele)
% MOD_GEO_DIR retourne la matrice de transformation homogène associée à
% l'organe terminal du modèle
%   THf = mod_geo_dir(modele)

% Vecteur contenant la longueur des segments
long_segment = modele.bodyLength;
    
% Vecteur contenant les configurations articulaires en rad
conf_artic = modele.getAngularPosition();

    THf = eye(4);
    n = length(long_segment);
    for i = 1:n
        L = long_segment(i);
        theta = conf_artic(i);
        R = [cos(theta), -sin(theta), 0;
             sin(theta),  cos(theta), 0;
             0,           0,          1];
     
        T = [L*cos(theta); L*sin(theta); 0];
        TH_segment = [R, T; 0, 0, 0, 1];
        THf = THf * TH_segment; 
    end

% A COMPLETER

end
