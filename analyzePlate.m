function [averageTemp, maxChangePoint] = analyzePlate(initialPlate, plate)
%  ANALYZEPLATE Take an nxm plate's average temperature after being it's temperature is updated. 
% Also finds index of the largest temperature difference between the initial and 
% final plate.
% 
% [averageTemp, maxChangePoint] = analyzePlate(initialPlate, plate)
    [rows, cols] = size(plate);
    
    % Computing the average temperature of the final plate
    averageTemp = mean(plate(:));
    
    % Calculates the temperature change for each point between the first and last iterations
    tempChange = abs(plate - initialPlate);
    
    % Find the index of the point with the maximum temperature change
    [~, maxChangePoint] = max(tempChange(:));
    
    % Convert the linear index to row and column indices
    [maxTempChangeRow, maxTempChangeCol] = ind2sub([rows, cols], maxChangePoint);
    
    % Displays result of the function
    fprintf('Average Temperature of the Plate: %.2f°C\n', averageTemp);
    fprintf('Point with the Maximum Temperature Change: Row %d, Column %d\n', maxTempChangeRow, maxTempChangeCol);
end