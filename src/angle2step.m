function step = angle2step(angle,offset)
% ANGLE2STEP convertit la valeur angulaire angle (rad) en une valeur de pas
% moteur step.
% OFFSET permet de spécifier à quelle valeur de pas moteur correspond la
% valeur angulaire 0.

% 180° is 2pi rad
% 300° is 5.23 rad

% 1023 steps is 5.23 rad
% step steps is angle rad

step = -angle*1023/5.23;
step = step + offset;