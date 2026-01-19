clear all
close all

%% 2.2/ Construction et affichage d’un 3R plan
% =========================================================================

% Question 2.2.1 : déclaration du modèle r3
% -------------------------------------------------------------------------
% CODE A COMPLETER
modele = robot('model',[0.5 , 0.3 , 0.2]);
% Question 2.2.2 : affichage du modèle
% -------------------------------------------------------------------------
% CODE A COMPLETER
modele.plot(0,'blue',0);
% Question 2.2.3 : robot r3 en [pi/2,0,0] + vérification graphique
% -------------------------------------------------------------------------
% CODE A COMPLETER
modele.setAngularPosition([pi/2 , 0 , 0]);
modele.plot(0,'blue',0);
%% 2.3/ Fonctionnalités élémentaires
%----------------------------------------------------------------------

% Question 2.3.1 : matrice de rotation d’un angle alpha autour de l’axe Z
% -------------------------------------------------------------------------
% CODE A COMPLETER
R = rotation_Z_etu(pi/2)
% Question 2.3.2 : retourne alpha à partir d’une matrice de rotation
% -------------------------------------------------------------------------
% CODE A COMPLETER
inv_rotation_Z_etu(rotation_Z_etu(pi/2))
% Question 2.3.3 : matrice de transformation homogène
% -------------------------------------------------------------------------
% CODE A COMPLETER
trans_homogene_etu(R,[1 , 0 , 0])
%% 2.4/ Calcul du modèle géométrique direct et inverse
%----------------------------------------------------------------------

% Question 2.4.1 : fonction matlab qui retourne les matrices de transformation homogène
% -------------------------------------------------------------------------
% CODE A COMPLETER
THf = mod_geo_dir_etu(modele);
disp('Matrice de transformation homogène finale :');
disp(THf);
% Question 2.4.2 : Tester la fonction mod_geo_dir_etu() 
% -------------------------------------------------------------------------
% CODE A COMPLETER
mod_geo_dir(modele)
% Question 2.4.3 : Utilisation du modèle inverse
% -------------------------------------------------------------------------
% CODE A COMPLETER
[a,b]=modele.mod_geo_inv(0.5 , 0.3 , pi/2)
modele.setAngularPosition([0.8003 -1.8407 2.6112])
figure, modele.plot(0,'red',0);
% Question 2.4.4 : cible [1.0 1.0 3*pi/2]
% -------------------------------------------------------------------------
% CODE A COMPLETER
[c,d]=modele.mod_geo_inv(1 , 1 , 3*pi/2)
modele.setAngularPosition([c(1),c(2),3*pi/2])
figure, modele.plot(0,'green',0);
%% 3) Génération de trajectoires par interpolation
% =========================================================================

% Question 3.1.1 : interpolation articulaire
% -------------------------------------------------------------------------
% CODE A COMPLETER

% Question 3.1.2 : avantages/inconvénients
% -------------------------------------------------------------------------

% Question 3.2.1 : interpolation opérationnelle
% -------------------------------------------------------------------------
% CODE A COMPLETER

% Question 3.2.2 : avantages/inconvénients
% -------------------------------------------------------------------------


