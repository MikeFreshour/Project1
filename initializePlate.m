function plate = initializePlate(n)
%  INITIALIZEPLATE Initialize an n x n square plate with internal temperature of 25 degrees celsius 
% and varying boundary temperatures.
% 
% plate = initializePlate(n)
plate = ones(n,n) * 25; % Initializes a "plate" as an nxn matrix with a value of 25 at each point.
plate(1,:) = 100; % Setting top boundary to 100
plate(n,:) = 50; % Setting bottom boundary to 50
plate(:, 1) = 0; % Setting left boundary to 0
plate(:, n) = 75; % Setting right boundary to 75
% Resolving ambiguities at the corners by taking the average of two
% adjacent boundary temperatures
plate(1,1) = 50; % Top left corner
plate(n,1) = 25; % Bottom left corner
plate(1,n) = 87.5; % Top right corner
plate(n,n) = 62.5; % Bottom right corner
end