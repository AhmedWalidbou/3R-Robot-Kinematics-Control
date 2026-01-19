function closest_vector = best_solution(angle_temp1, angle_temp2, angle_best)
    % Calculate the Euclidean distance between angle_temp1 and angle_best
    dist1 = norm(angle_temp1 - angle_best);
    
    % Calculate the Euclidean distance between angle_temp2 and angle_best
    dist2 = norm(angle_temp2 - angle_best);
    
    % Compare the distances and return the closest vector
    if dist1 < dist2
        closest_vector = angle_temp1;
    else
        closest_vector = angle_temp2;
    end
end