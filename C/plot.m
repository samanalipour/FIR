close all;
clear all;
clc

% Open the file
fileID = fopen('Cresult.txt', 'r');

% Read the output data from the file
output = fscanf(fileID, '%d');  % Assuming the data is floating-point numbers

% Close the file
fclose(fileID);

% Plot the data
figure;
plot(output);
title('Output Data Plot');
xlabel('Sample Number');
ylabel('Amplitude');
grid on;

% Perform THD calculation
thd(output)
