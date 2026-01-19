function [intermediate_configs] = interpolate_pos(x0, y0, theta0, x, y, theta, num_steps)
    % Function to interpolate between two poses in the operational space
    % Inputs:
    %   x0, y0, theta0 - Initial pose (x, y, theta)
    %   x, y, theta - Target pose (x, y, theta)
    %   num_steps - Number of intermediate configurations to compute
    %
    % Outputs:
    %   intermediate_configs - A matrix of size (num_steps, 3) where each row
    %                           represents an intermediate configuration (x, y, theta)

    % Initialize the matrix for storing intermediate configurations
    intermediate_configs = zeros(num_steps, 3);
    
    % Compute the step sizes for each dimension (x, y, and theta)
    step_size_x = (x - x0) / (num_steps + 1);
    step_size_y = (y - y0) / (num_steps + 1);
    step_size_theta = (theta - theta0) / (num_steps + 1);
    
    % Loop through each step to calculate intermediate configurations
    for i = 1:num_steps
        intermediate_configs(i, 1) = x0 + i * step_size_x;      % Intermediate x position
        intermediate_configs(i, 2) = y0 + i * step_size_y;      % Intermediate y position
        intermediate_configs(i, 3) = theta0 + i * step_size_theta; % Intermediate theta
    end
    intermediate_configs = [x0 y0 theta0 ;intermediate_configs;x y theta];
end