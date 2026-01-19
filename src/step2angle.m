function angle = step2angle(step,offset)
% STEP2ANGLE convertit la valeur de pas moteur STEP en une valeur angulaire
% angle exprimée en rad.
% OFFSET permet de spécifier à quelle valeur de pas moteur correspond la
% valeur angulaire 0.

% 180° is 2pi rad
% 300° is 5.23 rad

% 5.23 rad is 1023 steps
% angle rad is step steps

step_offsetted = step - offset;
angle = -(step_offsetted*5*pi/(3*1023));
