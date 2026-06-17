close all;
clear all;
clc

% Open the file
fileID = fopen('Cresult.txt', 'r');

% Read the output data from the file
output = fscanf(fileID, '%d');  % Assuming the data is floating-point numbers

% Close the file
fclose(fileID);

% Perform THD calculation
thd(output)


