% 6.7 
% виведення 2,50 і 100 ел-тів масиву t
clc; clear;
krok = 0.001;
t = 0:krok:1;
el2 = t(2);
el50 = t(50);
el100 = t(100);
fprintf('t2: %.4f\n', el2);
fprintf('t50: %.4f\n', el50);
fprintf('t100: %.4f\n', el100);