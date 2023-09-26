% Initialize the plate
n = 50; % Size of the plate
plate = initializePlate(n);

% Visualize and save the initial temperature distribution
figure;
imagesc(plate);
colorbar;
title('Initial Temperature Distribution');
saveas(gcf, 'initial_temperature.png');
