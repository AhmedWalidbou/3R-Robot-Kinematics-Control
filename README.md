# Projet Robotique - LU3MEE01 : Commande d'un robot sériel 3R

Ce projet, réalisé dans le cadre de l'unité **LU3MEE01 - Systèmes robotiques** à Sorbonne Université, porte sur la modélisation et le pilotage d'un robot sériel plan à trois degrés de liberté (3R) utilisant des moteurs DYNAMIXEL AX12.

##  Auteurs
* **Ahmed Walid BOUANZOUL**
* **Taha El Amine HADDOUCHE**
* **Rami Nadjib SAHOUANE**

##  Objectifs du Projet
* Caractérisation expérimentale des moteurs DYNAMIXEL[cite: 1581].
* Implémentation du Modèle Géométrique Direct (MGD) et Inverse (MGI)[cite: 1585].
* Génération de trajectoires complexes (ligne droite, cercle, étoile à 5 branches)[cite: 1568, 1569].
* Suivi en temps réel de la pose de l'effecteur dans l'espace opérationnel[cite: 1560].

##  Structure du Dépôt
* `/src` : Contient l'ensemble des scripts MATLAB (`.m`) et fonctions.
    * `mod_geo_dir_etu.m` : Calcul du modèle géométrique direct.
    * `mod_geo_inv.m` : Calcul du modèle géométrique inverse.
    * `circle_pos.m` & `projet_Robot_Bonus.m` : Scripts pour le tracé de formes complexes.
* `Report.pdf` : Compte-rendu détaillé des expériences et analyses théoriques.

## Installation et Utilisation
1.  Connectez le robot via l'interface U2D2 sur le port COM approprié (modifier la variable `PORT` dans les scripts).
2.  Ajoutez le dossier du projet au "Path" MATLAB.
3.  Lancez le script principal `projet_Robot_P2.m` ou `projet_Robot_Bonus.m` pour exécuter les simulations et commandes réelles.

##  Résultats
Le projet a permis de valider la précision du MGI avec une superposition quasi-parfaite entre les positions cibles (simulation) et les positions réelles mesurées sur le robot physique[cite: 2531].