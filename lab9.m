function lab9()
% лр є9 - розрахунок б≥оритм≥в людини
    clc; close all;
    % вх≥дн≥ дан≥
    mis = {'с≥чень','лютий','березень','кв≥тень','травень','червень', ...
           'липень','серпень','вересень','жовтень','листопад','грудень'};
    T     = [33 28 23];                 % пер≥оди: ≥нтелект., емоц., ф≥зичний
    nazvy = {'≥нтелектуальний (33 д.)', 'емоц≥йний (28 д.)', 'ф≥зичний (23 д.)'};
    kol   = {[0 0.45 0.74], [0.85 0.1 0.1], [0.1 0.6 0.2]};   % кольори л≥н≥й
    disp('розрахунок б≥оритм≥в людини');
    % ввод дати народженн€
    sogodni = floor(now);
    dv = datevec(sogodni);
    rik_zar = dv(1);
    disp(' ');
    disp('введ≥ть дату народженн€:');
    while true
        by = readInt('  р≥к (в≥д 1900): ', 1900, rik_zar);
        bm = readInt('  м≥с€ць (в≥д 1 до 12): ', 1, 12);
        nd = eomday(by, bm); % к≥льк≥сть дн≥в у цьому м≥с€ц≥ ≥з урахуванн€м високосного року
        bd = readInt(sprintf('  день (1-%d): ', nd), 1, nd);
        narodzh = datenum(by, bm, bd);
        if narodzh <= sogodni
            break;
        end
        disp('помилка: дата народженн€ не може бути у майбутньому');
    end
    % ввод терм≥ну (м≥с€ць/р≥к)
    disp(' ');
    disp('введ≥ть терм≥н, на €кий потр≥бно побудувати б≥оритми:');
    while true
        ty = readInt(sprintf('  р≥к (в≥д %d до 2100): ', by), by, 2100);
        tm = readInt('  м≥с€ць (в≥д 1 до 12): ', 1, 12);
        if ty*12 + tm >= by*12 + bm
            break;
        end
        disp('помилка: терм≥н не може бути ран≥ше за м≥с€ць народженн€');
    end
    % розрахунки
    N      = eomday(ty, tm);
    pershyi = datenum(ty, tm, 1);
    dni    = 1:N;
    % к-сть дн≥в в≥д дн€ народженн€ до кожного дн€ м≥с€ц€
    prozhyto = pershyi + dni - 1 - narodzh;
    Y_dni = sin(2*pi * prozhyto(:) * (1 ./ T));
    % с≥тка дл€ плавноњ синусоњди
    tt = 1:0.05:N;
    pr_tt = pershyi + tt - 1 - narodzh;
    Y = sin(2*pi * pr_tt(:) * (1 ./ T));
    % граф≥ки
    figure('Name', 'б≥оритми', 'NumberTitle', 'off', 'Color', 'w', ...
           'Position', [80 80 1150 620]);
    hold on;
    h = zeros(1, 3);
    for k = 1:3
        h(k) = plot(tt, Y(:,k), '-', 'Color', kol{k}, 'LineWidth', 1.8);
        % точки - значенн€ у конкретн≥ дн≥ (щоб бачити дан≥ на будь-€кий день)
        plot(dni, Y_dni(:,k), 'o', 'Color', kol{k}, 'MarkerFaceColor', kol{k}, ...
             'MarkerSize', 4, 'HandleVisibility', 'off');
    end
    plot([0.5 N+0.5], [0 0], 'k-', 'LineWidth', 1, 'HandleVisibility', 'off'); % в≥сь часу (0)

    set(gca, 'XLim', [0.5 N+0.5], 'XTick', 1:N, ...
             'YLim', [-1.1 1.1], 'YTick', -1:0.5:1, ...
             'FontName', 'Arial', 'FontSize', 10);
    grid on;
    title(sprintf(' б≥оритми дл€ вашоњ дати народженн€ %02d.%02d.%d\n терм≥н: %s %d року', ...
          bd, bm, by, mis{tm}, ty), 'FontName', 'Arial', 'FontSize', 13);
    xlabel(sprintf('дн≥ м≥с€ц€ (%s %d року)', mis{tm}, ty), 'FontName', 'Arial', 'FontSize', 11);
    ylabel('р≥вень б≥оритму (в≥д -1 до +1)', 'FontName', 'Arial', 'FontSize', 11);
    lg = legend(h, nazvy, 'Location', 'southoutside', 'Orientation', 'horizontal');
    set(lg, 'FontName', 'Arial');
    hold off;
    % висновки у ком. р€дку
    disp(' ');
    fprintf('дата народженн€: %02d.%02d.%d.  терм≥н: %s %d року.\n', bd, bm, by, mis{tm}, ty);
    fprintf('дн≥в, прожитих до 1-го числа м≥с€ц€: %d\n\n', pershyi - narodzh);
    disp('критичн≥ дн≥ (коли б≥оритм перетинаЇ нуль):');
    kryt = cell(1, 3);
    for k = 1:3
        v = Y_dni(:,k);
        v(abs(v) < 1e-9) = 0; % прибрати похибки обчислень
        c = find(v == 0)'; % день коли значенн€ р≥вне нулю
        z = find(v(1:end-1) .* v(2:end) < 0)'; % нуль м≥ж днем i та i+1
        kryt{k} = unique([c, z, z+1]);
        if isempty(kryt{k})
            tekst = 'немаЇ';
        else
            tekst = sprintf('%d, ', kryt{k});
            tekst = tekst(1:end-2); % прибрати останню кому
        end
        fprintf('  %-26s %s\n', nazvy{k}, tekst);
    end
    spilni = intersect(intersect(kryt{1}, kryt{2}), kryt{3});
    if ~isempty(spilni)
        tekst = sprintf('%d, ', spilni);
        fprintf('\n !!ус≥ три б≥оритми критичн≥ у дн≥!! %s\n', tekst(1:end-2));
    end
end
function v = readInt(prompt, lo, hi)
% зчитуЇ з клав≥атури ц≥ле число з д≥апазону [lo, hi]
% €кщо введено будь-що поза д≥апазоном - виводить пов≥домленн€ про помилку
    while true
        s = input(prompt, 's');
        v = str2double(s);
        if isscalar(v) && ~isnan(v) && v == fix(v) && v >= lo && v <= hi
            return;
        end
        fprintf('  помилка: введ≥ть ц≥ле число в≥д %d до %d \n', lo, hi);
    end
end