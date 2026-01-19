% L3 Elec/Méca – LU3MEE01
% TP2
%% clear data
clear all
clc
close all 
%% 2.1 Prise en main du contrôle des moteurs
%% =========================================================================
%% =========================================================================
%% initialization
% ID du moteur terminal
% Paramètres de la communications série
PORT = 13;       % A modifier avec le n° du port COM utilisé
robo = robot('real',PORT,1000000);  % Connexion aux moteurs

ID = [1,12,2];
speed=[50,50,50];
initial_pos=[512,512,512];
robo.setSpeed(ID,speed);
robo.setStepPosition(ID,initial_pos);
while (robo.isMoving(ID(1))||robo.isMoving(ID(2))||robo.isMoving(ID(3)))
end
pause(0.1);

IDi=ID(1);
offset = 0;
t=[];
pos=[];
step_par_sec=[];

%% 2.1.6 : utilisation de la fonction setStepPosition
% -------------------------------------------------------------------------
% À compléter
IDi=ID(3);
robo.setStepPosition(IDi,300);

%% 2.1.7 : utilisation de la fonction setSpeed
% -------------------------------------------------------------------------
% À compléter
IDi=ID(3);
speed(3)=100;
robo.setSpeed(IDi,speed(3));
robo.setStepPosition(IDi,600);

%% 2.2 Caractérisation des actionneurs
%% =========================================================================
%% =========================================================================
%% 2.2.8/9 : step2angle & test
% offset always in steps
offset=0;
step2angle(512,offset)
% gives 2.6176 rad
offset=512;
step2angle(512,offset)
% gives 0 rad

%% 2.2.10/11 : angle2step test
offset=0;
angle2step(2.6176,offset)
% gives 512 step
offset=512;
angle2step(0,offset)
% gives 512 step

%% 2.2.12 : tracé des positions en fonction du temps
% -------------------------------------------------------------------------
% À compléter
IDi=ID(3);
speed(3)=200;
robo.setSpeed(IDi,speed(3));

robo.setStepPosition(IDi,0);
while(robo.isMoving(IDi))
end
pause(0.1);

t=[0];
pos=[robo.getStepPosition(IDi)];
robo.setStepPosition(IDi,1023);
tic;
while(robo.isMoving(IDi))
          pos=[pos robo.getStepPosition(IDi)];
          t=[t toc];
end
pause(0.1);

robo.setStepPosition(IDi,512);
while(robo.isMoving(IDi))
end

rad_pos=step2angle(pos,512);
deg_pos=rad2deg(rad_pos);

figure(1);
plot(t,pos);
grid on ;
title(['Robot position (steps) as a function of time; speed : ',num2str(speed(3)),' step/s']);
xlabel('time (sec)');
ylabel('Position (steps)');

figure(2);
plot(t,rad_pos);
grid on ;
title(['Robot position (radians) as a function of time; speed : ',num2str(speed(3)),' step/s']);
xlabel('time (sec)');
ylabel('Position (radian)');

figure(3);
plot(t,deg_pos);
grid on ;
title(['Robot position (degrees) as a function of time; speed : ',num2str(speed(3)),' step/s']);
xlabel('time (sec)');
ylabel('Position (degree)');

%% 2.2.13 : test val2speed
val2speed(angle2step(2*pi,0)/60)
% 2pi rad in 1 sec is 1 RPS which is 60 RPM
% so this gives 1 RPM

%% 2.2.14 : tracé des vitesses en fonction du temps
% -------------------------------------------------------------------------
% À compléter
IDi=ID(3);
speed(3)=100;
robo.setSpeed(IDi,speed(3));

robo.setStepPosition(IDi,250);
while(robo.isMoving(IDi))
end
pause(0.1);

t=[0];
pos=[robo.getStepPosition(IDi)];
step_par_sec=[robo.getSpeed(IDi)];
robo.setStepPosition(IDi,950);
tic;
while(robo.isMoving(IDi))
          pos=[pos robo.getStepPosition(IDi)];
          step_par_sec=[step_par_sec robo.getSpeed(IDi)];
          t=[t toc];
end
pause(0.1);

robo.setStepPosition(IDi,512);
while(robo.isMoving(IDi))
end

RPM=val2speed(step_par_sec);

figure(1);
plot(t,pos);
grid on ;
title(['Robot position (steps) as a function of time; speed : ',num2str(speed(3)),' step/s']);
xlabel('time (sec)');
ylabel('Position (steps)');

figure(2);
plot(t,RPM);
grid on ;
title(['RPM (rev/min) as a function of time; speed : ',num2str(speed(3)),' step/s']);
xlabel('time (sec)');
ylabel('RPM (rev/min)');
%% 2.2.15 : tracé des positions estimées par différence finie
% -------------------------------------------------------------------------
% À compléter
IDi=ID(3);
speed(3)=100;
robo.setSpeed(IDi,speed(3));

robo.setStepPosition(IDi,250);
while(robo.isMoving(IDi))
end
pause(0.1);

t=[0];
pos=[robo.getStepPosition(IDi)];
step_par_sec=[robo.getSpeed(IDi)];
robo.setStepPosition(IDi,850);
tic;
while(robo.isMoving(IDi))
          pos=[pos robo.getStepPosition(IDi)];
          step_par_sec=[step_par_sec robo.getSpeed(IDi)];
          t=[t toc];
end 
RPM=val2speed(step_par_sec);
dif_step_par_sec=pos2speed(pos,t);
dif_RPM=val2speed(dif_step_par_sec);

figure(1);
plot(t,pos);
grid on ;
title(['Robot position (steps) as a function of time; speed : ',num2str(speed(3)),' step/s']);
xlabel('time (sec)');
ylabel('Position (steps)');

figure(2);
plot(t,RPM,'r','DisplayName','getSpeed function');
hold on;
plot(t,dif_RPM,'b','DisplayName','finite difference method');
title(['RPM (rev/min) as a function of time; speed : ',num2str(speed(3)),sprintf(' step/s\nRed : using getSpeed function\nBlue : using finite differnce method')]);
xlabel('time (sec)');
ylabel('RPM (rev/min)');
grid on ;
hold off;
%% 2.2.16 : répétabilité des vitesses et positions 
% -------------------------------------------------------------------------
% À compléter
IDi=ID(3);
speed(3)=200;
robo.setSpeed(IDi,speed(3));

robo.setStepPosition(IDi,250);
while(robo.isMoving(IDi))
end
pause(0.1);

t=[0];
pos=[robo.getStepPosition(IDi)];
step_par_sec=[robo.getSpeed(IDi)];
robo.setStepPosition(IDi,750);
tic;
while(robo.isMoving(IDi))
          pos=[pos robo.getStepPosition(IDi)];
          step_par_sec=[step_par_sec robo.getSpeed(IDi)];
          t=[t toc];
end 
RPM=val2speed(step_par_sec);
dif_step_par_sec=pos2speed(pos,t);
dif_RPM=val2speed(dif_step_par_sec);

figure(1);
plot(t,pos);
grid on ;
title(['Robot position (steps) as a function of time; speed : ',num2str(speed(3)),' step/s']);
xlabel('time (sec)');
ylabel('Position (steps)');

figure(2);
plot(t,RPM,'r','DisplayName','getSpeed function');
hold on;
plot(t,dif_RPM,'b','DisplayName','finite difference method');
title(['RPM (rev/min) as a function of time; speed : ',num2str(speed(3)),sprintf(' step/s\nRed : using getSpeed function\nBlue : using finite differnce method')]);
xlabel('time (sec)');
ylabel('RPM (rev/min)');
grid on ;
hold off;

%% 2.2.17 : mechanical limit of servo motor
IDi=ID(1);
speed(1)=100;
robo.setSpeed(IDi,speed(1));

robo.setStepPosition(IDi,0);
while(robo.isMoving(IDi))
end
pause(0.1);

t=[0];
pos=[robo.getStepPosition(IDi)];
robo.setStepPosition(IDi,1023);
tic;
while(robo.isMoving(IDi))
          pos=[pos robo.getStepPosition(IDi)];
          t=[t toc];
end
pause(0.1);

robo.setStepPosition(IDi,512);
while(robo.isMoving(IDi))
end

lim_min=pos(1)
% recorded 17
lim_max=pos(end)
% recorded 1020

figure(1);
plot(t,pos);
grid on ;
title(['Robot position (steps) as a function of time; speed : ',num2str(speed(1)),' step/s']);
xlabel('time (sec)');
ylabel('Position (steps)');
%% 2.2.18 : test limit function
limit(1023,lim_min,lim_max)
limit(512,lim_min,lim_max)
limit(0,lim_min,lim_max)
%% 2.2.19 : tracé des positions en fonction du temps pour le 1er moteur
% -------------------------------------------------------------------------
% À compléter
IDi=ID(1);
speed(1)=200;
robo.setSpeed(IDi,speed(1));

robo.setStepPosition(IDi,300);
while(robo.isMoving(IDi))
end
pause(0.1);

t=[0];
pos=[robo.getStepPosition(IDi)];
robo.setStepPosition(IDi,600);
tic;
while(robo.isMoving(IDi))
          pos=[pos robo.getStepPosition(IDi)];
          t=[t toc];
end

figure(1);
plot(t,pos);
grid on ;
title(['Robot position (steps) as a function of time; speed : ',num2str(speed(1)),' step/s']);
xlabel('time (sec)');
ylabel('Position (steps)');

%% 2.3 Maquette du robot 3R plan
% =========================================================================
% À compléter
%% 2.3.20/21/22/23 : schema cinematique
clear all
clc
close all 
% ID du moteur terminal
% Paramètres de la communications série
PORT = 13;       % A modifier avec le n° du port COM utilisé
robo = robot('real',PORT,1000000);  % Connexion aux moteurs
modele = robot('model',[6.8 , 6.8 , 8.9]);
% for last arm length 6.3 for short and 8.9 for long
ID = [1,12,2];
speed=[50,50,50];
initial_pos=[1023-712,1023-512,1023-312];

modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
modele.plot(0,'blue',0);
xlim([-30 30]);  
ylim([-30 30]);
xlabel("x axis (cm)");
ylabel("y axis (cm)");
title("Model simulation of the robot");

pause(1);

robo.setSpeed(ID,speed);
robo.setStepPosition(ID,initial_pos);
while (robo.isMoving(ID(1))||robo.isMoving(ID(2))||robo.isMoving(ID(3)))
    modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
    figure(1);
    modele.plot(0,'blue',0);
end

T=mod_geo_dir(modele)
phy=acos(T(1,1))
x=T(1,4)
y=T(2,4)