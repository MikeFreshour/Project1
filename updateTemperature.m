function newPlate = updateTemperature(plate) 
%  UPDATETEMPERATURE Update a nxm plate's interior temperature by the average of it's surrounding 
% four points.
% 
% newplate = updateTemperature(plate)
% 
% Can be iterated multiple times to show temperature change over time.
[rows, columns] = size(plate); % getting the dimensions of the inputted plate
newPlate = plate; % initialize the new plate to be the same as the inputted plate
for i = 2:(rows - 1) % iterating through the interior of the plate
        for j = 2:(columns - 1) % iterating through the interior of the plate
            averageTemp = (plate(i-1, j) + plate(i+1, j) + plate(i, j-1) + plate(i, j+1)) / 4; % Average of neighboring temperatures
            newPlate(i, j) = averageTemp; % Update the temperature of the current point
        end
    end
end