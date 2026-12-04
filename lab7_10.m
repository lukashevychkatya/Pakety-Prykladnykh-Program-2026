% 6.10 
% min/max значення масиву t
clc; clear;
krok = 0.001;
t = 0:krok:1;
Max = max(t);
Min = min(t);
fprintf('Мінімальне t: %.4f\n', Min);
fprintf('Максимальне t: %.4f\n', Max);