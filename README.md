# Project1
AMS 325 First project
This branch (master) contains all necessary files for the project. It includes updateTemperature, initializePlate, and analyzePlate functions with respective names,
as well as the entire main script given in the project outline. The initializePlate function creates a square nxn "plate" with internal values all 25, and temperature values varying around the borders.
The updateTemperature function takes the values on the created plate and changes them so they are the average of the four points around each point (except for the borders).
In the main script, this is iterated many times to visualize how temperature changes over time.
The analyzePlate function then gives a brief analysis of the final plate, returning the average temperature of the plate after changing, and the index of the value that changed the most after being iterated through the updateTemperature function.

To run this code, download all files in the master branch, and run the main script.
