function new_pos = limit(pos, val_min, val_max)
    % LIMIT limits the inpute of setPosition function to avoid stalling of
    % the motor (physical damage)
    % to stay in the range machanically accessible
        if pos > val_max
            new_pos = val_max;
            disp("Out of range ! Corrected to maximum value")
        elseif pos < val_min
            new_pos = val_min;
            disp("Out of range ! Corrected to minimum value")
        else
            new_pos = pos;
        end
end
