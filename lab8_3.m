% 9.3
%  СЛАР через оператор \
clear; clc;
var_num = 10; % варіант
A_base = [ 1.2  0.3 -0.2;
           0.5  2.1  1.3;
          -0.9  0.7  5.6];
b_base = [1.3; 
          3.9; 
          5.4];
      
% множення коефіцієнтів системи на номер варіанту - 10
A_sys = A_base * var_num;
b_sys = b_base * var_num;

x = A_sys \ b_sys;

% має співпасти з b_sys
D = A_sys * x;

disp('Матриця коефіцієнтів A_sys:');
disp(A_sys);
disp('Вектор правих частин b_sys:');
disp(b_sys);
disp('Отримані корені системи:');
disp(x);
disp('Перевірка:');
disp(D);