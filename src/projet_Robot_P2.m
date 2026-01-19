%% modeles direct et inverse
clear all
clc
close all
%% 3.2.1/2 : schema cinematique
% ID du moteur terminal
% Paramètres de la communications série
PORT = 5;       % A modifier avec le n° du port COM utilisé
robo = robot('real',PORT,1000000);  % Connexion aux moteurs
modele = robot('model',[6.8 , 6.8 , 8.9]);

ID = [1,2,3];
speed=[18,18,18];
initial_pos=[1023-412,1023-312,1023-712];

modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
modele.plot(0,'blue',0);
xlim([-30 30]);  
ylim([-30 30]);
grid on;
xlabel("x axis (cm)");
ylabel("y axis (cm)");
title("Model simulation of the robot : Initial position");

figure(2);
modele.plot(0,'blue',0);
xlim([-30 30]);  
ylim([-30 30]);
grid on;
xlabel("x axis (cm)");
ylabel("y axis (cm)");
title("Model simulation of the robot : Final position");
pause(1);

robo.setSpeed(ID,speed);
robo.setStepPosition(ID,initial_pos);
while (robo.isMoving(ID(1))||robo.isMoving(ID(2))||robo.isMoving(ID(3)))
    modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
    figure(2);
    modele.plot(0,'blue',0);
end

%% 3.2.3 : determiner pos avec mod_geo_dir
% ID du moteur terminal
% Paramètres de la communications série
PORT = 11;       % A modifier avec le n° du port COM utilisé
robo = robot('real',PORT,1000000);  % Connexion aux moteurs
modele = robot('model',[6.8 , 6.8 , 8.9]);

ID = [2,3,8];
speed=[18,18,18];
angle=[pi/3 pi/2 -pi/3];

modele.setAngularPosition(angle);
T=modele.mod_geo_dir();
pos=[T(1,4) T(2,4) acos(T(1,1))];
modele.plot(0,'green',0);
xlim([-30 30]);  
ylim([-30 30]);
grid on;
xlabel("x axis (cm)");
ylabel("y axis (cm)");
title("Expected final position of the robot (x , y , phy)",pos);

modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
figure(2)
modele.plot(0,'blue',0);
xlim([-30 30]);  
ylim([-30 30]);
grid on;
xlabel("x axis (cm)");
ylabel("y axis (cm)");
title("Model simulation of the robot");

pos_step=[angle2step(angle(1),1023-205), angle2step(angle(2),512), angle2step(angle(3),512)];
robo.setSpeed(ID,speed);

pause(1);

robo.setStepPosition(ID,limit(pos_step,50,1000));
while (robo.isMoving(ID(1))||robo.isMoving(ID(2))||robo.isMoving(ID(3)))
    modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
    figure(2);
    modele.plot(0,'blue',0);
end
%% 3.2.4 : trajectory
PORT = 11;       % A modifier avec le n° du port COM utilisé
robo = robot('real',PORT,1000000);  % Connexion aux moteurs
modele = robot('model',[6.8 , 6.8 , 8.9]);

ID = [2,3,8];
speed=[18,18,18];
pos_fin=[1023-412,1023-312,1023-712];

modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
T=modele.mod_geo_dir();
x=[T(1,4)];
y=[T(2,4)];
modele.plot(0,'blue',0);
xlim([-30 30]);  
ylim([-30 30]);
grid on;
xlabel("x axis (cm)");
ylabel("y axis (cm)");
title("Model simulation of the robot : Initial position");

figure(2);
hold on;
modele.plot(0,'blue',0);
xlim([-30 30]);  
ylim([-30 30]);
plot(x,y,'Color','red');
grid on;
xlabel("x axis (cm)");
ylabel("y axis (cm)");
title("Model simulation of the robot : Final position");
hold off;

pause(1);

robo.setSpeed(ID,speed);
robo.setStepPosition(ID,pos_fin);
while (robo.isMoving(ID(1))||robo.isMoving(ID(2))||robo.isMoving(ID(3)))
    modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
    T=modele.mod_geo_dir();
    x=[x T(1,4)];
    y=[y T(2,4)];
    figure(2);
    hold on;
    modele.plot(0,'blue',0);
    plot(x,y,'Color','red');
    hold off;
end
%% 3.2.5 : Determine angles avec mod_geo_inv
PORT = 11;       % A modifier avec le n° du port COM utilisé
robo = robot('real',PORT,1000000);  % Connexion aux moteurs
modele = robot('model',[6.8 , 6.8 , 8.9]);

ID = [2,3,8];
speed=[18,18,18];
pos=[15 15 pi/3];

angle=modele.mod_geo_inv(pos(1),pos(2),pos(3));
modele.setAngularPosition(angle);
modele.plot(0,'green',0);
xlim([-30 30]);  
ylim([-30 30]);
grid on;
xlabel("x axis (cm)");
ylabel("y axis (cm)");
title("Expected final position of the robot (x , y , phy)",pos);

modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
figure(2)
modele.plot(0,'blue',0);
xlim([-30 30]);  
ylim([-30 30]);
grid on;
xlabel("x axis (cm)");
ylabel("y axis (cm)");
title("Model simulation of the robot");

pos_step=[angle2step(angle(1),1023-205), angle2step(angle(2),512), angle2step(angle(3),512)];
robo.setSpeed(ID,speed);

pause(1);

robo.setStepPosition(ID,limit(pos_step,50,1000));
while (robo.isMoving(ID(1))||robo.isMoving(ID(2))||robo.isMoving(ID(3)))
    modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
    figure(2);
    modele.plot(0,'blue',0);
end
%% 3.2.6 : pose en temps reel du robot
PORT = 5;       % A modifier avec le n° du port COM utilisé
robo = robot('real',PORT,1000000);  % Connexion aux moteurs
modele = robot('model',[6.8 , 6.8 , 8.9]);

ID = [1,2,3];
speed=[18,18,18];
pos_fin=[1023-412,1023-312,1023-712];

modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
T=modele.mod_geo_dir();
x=[T(1,4)];
y=[T(2,4)];
modele.plot(0,'blue',0);
xlim([-30 30]);  
ylim([-30 30]);
grid on;
xlabel("x axis (cm)");
ylabel("y axis (cm)");
title("Model simulation of the robot : Initial position");

figure(1);
hold on;
modele.plot(0,'blue',0);
xlim([-30 30]);  
ylim([-30 30]);
plot(x,y,'Color','red');
grid on;
xlabel("x axis (cm)");
ylabel("y axis (cm)");
title("Model simulation of the robot");
hold off;

pause(1);

robo.setSpeed(ID,speed);
robo.setStepPosition(ID,pos_fin);
while (robo.isMoving(ID(1))||robo.isMoving(ID(2))||robo.isMoving(ID(3)))
    modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
    T=modele.mod_geo_dir();
    x=[x T(1,4)];
    y=[y T(2,4)];
    figure(1);
    hold on;
    modele.plot(0,'blue',0);
    plot(x,y,'Color','red');
    hold off;
end

%% extra : test interpolate_pos
clear all
clc
close all
configs = interpolate_pos(5,5,0,-5,5,pi,5)