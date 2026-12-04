% 6.15
%побудова графіків
clc; clear;
krok = 0.001;
t = 0:krok:1;
y1 = cos(pi * t).^2;
y2 = sin(pi * t);
figure;
plot(t, y1, 'r-', t, y2, 'b--', 'LineWidth', 1.5);
grid on;
title('Графіки функцій cos і sin');
xlabel('t');
ylabel('y');
legend('cos^2(\pi t)', 'sin(\pi t)');