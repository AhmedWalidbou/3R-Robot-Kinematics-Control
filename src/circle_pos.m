function positions = circle_pos(diameter, center, num_points, start_angle, end_angle)
    % Initialize parameters
    radius = diameter / 2;  % Radius of the circle
    
    % Create a vector of angles from start_angle to end_angle
    angles = linspace(start_angle, end_angle, num_points);
    
    % Create angles for full circle (0 to 2*pi)
    circle_angles = linspace(0, 2*pi, num_points);
    
    % Pre-allocate matrix to store positions and angles
    positions = zeros(num_points, 3);
    
    % Calculate the (x, y) positions for each angle along the circle
    for i = 1:num_points
        % Full circle parametrization
        x = center(1) + radius * cos(circle_angles(i));
        y = center(2) + radius * sin(circle_angles(i));
        
        % Assign the (x, y, angle) to positions matrix
        positions(i, :) = [x, y, angles(i)];
    end
end
