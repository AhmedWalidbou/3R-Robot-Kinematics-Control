function RPM = val2speed(step_par_sec)
% VAL2SPEED convertit la valeur de vitesse step/sec lue sur le moteur en une 
% valeur de vitesse RPM exprimée en tour/min.

% step/s step is 1023 step
% angle/s deg is 300 deg

% angle/s is 360 deg
% RPS is 1 RPS

% RPM is 60 RPS

RPM=60*(step_par_sec*5/1023)/6;