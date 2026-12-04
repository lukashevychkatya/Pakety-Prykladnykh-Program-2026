% 9.2
% обчислення виразу R = (A + C) * B^3 * (A - C)^T
clear; clc;
A = [5 3 -2; 4 2 3];
B = [4 3 -1; 2 7 7; -5 1 2];
C = [3 -1 4; 5 2 0];

sum_AC = A + C;
diff_AC = A - C;

diff_AC_T = diff_AC'; 
B_cubed = B^3;
R = sum_AC * B_cubed * diff_AC_T;

disp('Результат обчислення:');
disp(R);