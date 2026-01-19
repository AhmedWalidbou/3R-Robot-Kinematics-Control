function speed= pos2speed(pos,t)
    % Calcule la vitesse par différence finie
    
    dp = diff(pos);  % Difference in position
    dt = diff(t);    % Difference in time

    speed = [(pos(2)-pos(1))/(t(2)-t(1)) , dp ./ dt];
end

