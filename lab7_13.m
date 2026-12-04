% 6.13
%xарактеристики масиву y (довжина, 2,50,100й ел-ти, добуток, сума, min, max)
clc; clear;
krok = 0.001;
t = 0:krok:1;
y = sin(pi * t);
L2 = length(y);
el21 = y(2);
el22 = y(50);
el23 = y(100);
D2 = prod(y);
S2 = sum(y);
Max2 = max(y);
Min2 = min(y);
fprintf('Довжина масиву: %d\n', L2);
fprintf('2 елемент: %.4f\n', el21);
fprintf('50 елемент: %.4f\n', el22);
fprintf('100 елемент: %.4f\n', el23);
fprintf('Добуток: %g\n', D2);
fprintf('Сума елементів: %.4f\n', S2);
fprintf('Макс. значення: %.4f\n', Max2);
fprintf('Мін. значення: %.4f\n', Min2);