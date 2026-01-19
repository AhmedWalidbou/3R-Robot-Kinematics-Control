% Paramètres de la communications série
PORT = 6;       % A modifier avec le n° du port COM utilisé
robo = robot('real',PORT,1000000);  % Connexion aux moteurs
ID = [1,2,3];
IDi=ID(3);
t=[];
pos=[];
RPM=[];
robo.setSpeed(ID,[50,50,50]);
robo.setStepPosition(ID,[512,512,512]);
while(robo.isMoving(IDi))
end

speed = 50;
robo.setSpeed(IDi,speed)
robo.setStepPosition(IDi,840)
tic;
while(robo.isMoving(IDi))
          pos=[pos robo.getStepPosition(IDi)];
          RPM=[RPM robo.getSpeed(IDi)];
          t=[t toc];
end 
time=toc
figure(1);
plot(t,pos);
grid on ;
title(['position robot, speed : ',num2str(speed),' pas/s'])
xlabel('temps');
ylabel('position');

figure(2);
plot(t,RPM);
grid on ;
title(['robot speed, speed : ',num2str(speed),' pas/s'])
xlabel('temps');
ylabel('speed pas/s');