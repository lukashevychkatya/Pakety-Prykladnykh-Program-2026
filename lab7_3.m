% 6.3 
% знаходження значення функції y = sin(pi * t)
clc; clear;
krok = 0.001;
t = 0:krok:1;
y = sin(pi * t);
disp('Перші елементи вектора y = sin(pi*t):');
disp(y(1:11));