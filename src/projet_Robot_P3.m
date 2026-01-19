%% generation de trajectoires
clear all
clc
close all
%% 3.3 : draw a shape using trajectories
PORT = 14;       % A modifier avec le n° du port COM utilisé
robo = robot('real',PORT,1000000);  % Connexion aux moteurs
modele = robot('model',[6.8 , 6.8 , 8.9]);

ID = [1,2,3];
speed=[15,15,15];
posi =[0 20 pi/2];
posf =[-5 10 pi];

pos = interpolate_pos(posi(1),posi(2),posi(3),posf(1),posf(2),posf(3),98);
[angle_temp1 , angle_temp2] = modele.mod_geo_inv(posi(1),posi(2),posi(3));
angle_best = [step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)];
angle_best = best_solution(angle_temp1 , angle_temp2 ,angle_best);
angle = [angle_best];
pos_step=[angle2step(angle(1),1023-205), angle2step(angle(2),512), angle2step(angle(3),512)];
for i = 2:length(pos)
     [angle_temp1 , angle_temp2] = modele.mod_geo_inv(pos(i,1),pos(i,2),pos(i,3));
     angle_best = best_solution(angle_temp1 , angle_temp2 ,angle_best);
     angle=[angle ; angle_best];
     pos_step=[pos_step ; [angle2step(angle(i,1),1023-205), angle2step(angle(i,2),512), angle2step(angle(i,3),512)]];
end

modele.plot(0,'blue',0);
xlim([-30 30]);  
ylim([-30 30]);
grid on;
xlabel("x axis (cm)");
ylabel("y axis (cm)");
title("Real time Robot modelisation");

pause(1);

robo.setSpeed(ID,speed);
robo.setStepPosition(ID,limit(pos_step(1,:),50,950));
while (robo.isMoving(ID(1))||robo.isMoving(ID(2))||robo.isMoving(ID(3)))
    modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
    figure(1);
    modele.plot(0,'blue',0);
end

T=modele.mod_geo_dir();
x=[T(1,4)];
y=[T(2,4)];

pause(1);

for j= 1:length(pos_step)
    robo.setStepPosition(ID,limit(pos_step(j,:),50,950));
    while (robo.isMoving(ID(1))||robo.isMoving(ID(2))||robo.isMoving(ID(3)))
        modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
        T=modele.mod_geo_dir();
        x=[x T(1,4)];
        y=[y T(2,4)];
        figure(1);
        modele.plot(0,'blue',1);
    end
end

figure(2);
plot(x,y,'Color','red','LineWidth',2);
xlim([-30 30]);  
ylim([-30 30]);
grid on;
xlabel("x axis (cm)");
ylabel("y axis (cm)");
title("Trajectory of the robot");

%% generation de trajectoires
clear all
clc
close all
%% 3.3.Bonus.star : draw a star
PORT = 15;       % A modifier avec le n° du port COM utilisé
robo = robot('real',PORT,1000000);  % Connexion aux moteurs
modele = robot('model',[6.8 , 6.8 , 8.9]);

ID = [1,12,2];
speed=[15,15,15];

pos0 =[3.2  11.9 0];
pos1 =[14.8 10.9 0];
pos2 =[5.5  3    -pi/3];
pos3 =[9    17   pi/6];
pos4 =[12.5  3   -pi/6];

pos = [interpolate_pos(pos0(1),pos0(2),pos0(3),pos1(1),pos1(2),pos1(3),98) 
       interpolate_pos(pos1(1),pos1(2),pos1(3),pos2(1),pos2(2),pos2(3),98) 
       interpolate_pos(pos2(1),pos2(2),pos2(3),pos3(1),pos3(2),pos3(3),98) 
       interpolate_pos(pos3(1),pos3(2),pos3(3),pos4(1),pos4(2),pos4(3),98) 
       interpolate_pos(pos4(1),pos4(2),pos4(3),pos0(1),pos0(2),pos0(3),98)];

[angle_temp1 , angle_temp2] = modele.mod_geo_inv(pos0(1),pos0(2),pos0(3));
angle_best = [step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)];
angle_best = best_solution(angle_temp1 , angle_temp2 ,angle_best);
angle = [angle_best];
pos_step=[angle2step(angle(1),1023-205), angle2step(angle(2),512), angle2step(angle(3),512)];
for i = 2:length(pos)
     [angle_temp1 , angle_temp2] = modele.mod_geo_inv(pos(i,1),pos(i,2),pos(i,3));
     angle_best = best_solution(angle_temp1 , angle_temp2 ,angle_best);
     angle=[angle ; angle_best];
     pos_step=[pos_step ; [angle2step(angle(i,1),1023-205), angle2step(angle(i,2),512), angle2step(angle(i,3),512)]];
end

modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
modele.plot(0,'blue',0);
xlim([-30 30]);  
ylim([-30 30]);
grid on;
xlabel("x axis (cm)");
ylabel("y axis (cm)");
title("Real time Robot modelisation");

pause(1);

robo.setSpeed(ID,speed);
robo.setStepPosition(ID,limit(pos_step(1,:),50,950));
while (robo.isMoving(ID(1))||robo.isMoving(ID(2))||robo.isMoving(ID(3)))
    modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
    figure(1);
    modele.plot(0,'blue',0);
end

T=modele.mod_geo_dir();
x=[T(1,4)];
y=[T(2,4)];

pause(1);

for j= 1:length(pos_step)
    robo.setStepPosition(ID,limit(pos_step(j,:),50,950));
    while (robo.isMoving(ID(1))||robo.isMoving(ID(2))||robo.isMoving(ID(3)))
        modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
        T=modele.mod_geo_dir();
        x=[x T(1,4)];
        y=[y T(2,4)];
        figure(1);
        modele.plot(0,'blue',1);
    end
end

figure(2);
plot(x,y,'Color','red','LineWidth',2);
xlim([-30 30]);  
ylim([-30 30]);
grid on;
xlabel("x axis (cm)");
ylabel("y axis (cm)");
title("Trajectory of the robot");

%% generation de trajectoires
clear all
clc
close all
%% 3.3.Bonus.circle : draw a circle
PORT = 12;       % A modifier avec le n° du port COM utilisé
robo = robot('real',PORT,1000000);  % Connexion aux moteurs
modele = robot('model',[6.8 , 6.8 , 8.9]);

ID = [1,2,3];
speed=[15,15,15];

diameter = 8;
center = [15 15];
angle_ini = 0;
angle_fin =-pi/4;

pos = circle_pos(diameter, center, 10 , angle_ini, angle_fin);

[angle_temp1 , angle_temp2] = modele.mod_geo_inv(pos(1,1),pos(2,1),pos(3,1));
angle_best = [step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)];
angle_best = best_solution(angle_temp1 , angle_temp2 ,angle_best);
angle = [angle_best];
pos_step=[angle2step(angle(1),1023-205), angle2step(angle(2),512), angle2step(angle(3),512)];
for i = 2:length(pos)
     [angle_temp1 , angle_temp2] = modele.mod_geo_inv(pos(i,1),pos(i,2),pos(i,3));
     angle_best = best_solution(angle_temp1 , angle_temp2 ,angle_best);
     angle=[angle ; angle_best];
     pos_step=[pos_step ; [angle2step(angle(i,1),1023-205), angle2step(angle(i,2),512), angle2step(angle(i,3),512)]];
end

modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
modele.plot(0,'blue',0);
xlim([-30 30]);  
ylim([-30 30]);
grid on;
xlabel("x axis (cm)");
ylabel("y axis (cm)");
title("Real time Robot modelisation");

pause(1);

robo.setSpeed(ID,speed);
robo.setStepPosition(ID,limit(pos_step(1,:),50,950));
while (robo.isMoving(ID(1))||robo.isMoving(ID(2))||robo.isMoving(ID(3)))
    modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
    figure(1);
    modele.plot(0,'blue',0);
end

T=modele.mod_geo_dir();
x=[T(1,4)];
y=[T(2,4)];

pause(1);

for j= 1:length(pos_step)
    robo.setStepPosition(ID,limit(pos_step(j,:),50,950));
    while (robo.isMoving(ID(1))||robo.isMoving(ID(2))||robo.isMoving(ID(3)))
        modele.setAngularPosition([step2angle(robo.getStepPosition(ID(1)),1023-205),step2angle(robo.getStepPosition(ID(2)),512),step2angle(robo.getStepPosition(ID(3)),512)]);
        T=modele.mod_geo_dir();
        x=[x T(1,4)];
        y=[y T(2,4)];
        figure(1);
        modele.plot(0,'blue',1);
    end
end

figure(2);
plot(x,y,'Color','red','LineWidth',2);
xlim([-30 30]);  
ylim([-30 30]);
grid on;
xlabel("x axis (cm)");
ylabel("y axis (cm)");
title("Trajectory of the robot");