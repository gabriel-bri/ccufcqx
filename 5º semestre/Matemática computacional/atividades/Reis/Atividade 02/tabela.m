function tabela

  N   = 1000;   % iteracoes 
  tol = 1e-10;  % tolerancia
  dados = {
    'f01: x^3 - x - 2'       , @(x) x.^3 - x - 2       ,  1.5 , 0.5 ;
    'f02: cos(x) - x'         , @(x) cos(x) - x          ,  0.7 , 0.5 ;
    'f03: exp(x) - 3x'        , @(x) exp(x) - 3*x        ,  1.5 , 0.5 ;
    'f04: x^2 - 2'            , @(x) x.^2 - 2            ,  1.4 , 0.5 ;
    'f05: sin(x) - x/2'       , @(x) sin(x) - x/2        ,  1.9 , 0.5 ;
    'f06: x*exp(x) - 1'       , @(x) x.*exp(x) - 1       ,  0.6 , 0.5 ;
    'f07: log(x) - cos(x)'    , @(x) log(x) - cos(x)     ,  1.3 , 0.5 ;
    'f08: x^3 - 2x - 5'       , @(x) x.^3 - 2*x - 5     ,  2.1 , 0.5 ;
    'f09: tan(x) - x - 0.5'   , @(x) tan(x) - x - 0.5   , -1.1 , 0.5 ;
    'f10: x^5 - x - 1'        , @(x) x.^5 - x - 1       ,  1.2 , 0.5 ;
  };

  nf = size(dados, 1);

  % imprime o cabecalho da tabela
  sep = repmat('-', 1, 72);
  fprintf('\n%s\n', sep);
  fprintf('%-34s | %14s | %14s\n', 'Funcao', 'sec2 (iter)', 'sec3 (iter)');
  fprintf('%s\n', sep);

  % roda os dois metodos
  for k = 1:nf
    desc = dados{k,1};
    f    = dados{k,2};
    a    = dados{k,3};
    h    = dados{k,4};

    x1 = a - h;
    x2 = a;
    x3 = a + h;

    [~, cnt2, ok2] = sec2(f, x1, x2,     N, tol);
    [~, cnt3, ok3] = sec3(f, x1, x2, x3, N, tol);

    % se nao convergiu, mostra aviso em vez do numero
    if ok2
      col2 = sprintf('%14d', cnt2);
    else
      col2 = sprintf('%14s', 'NAO CONV.');
    end

    if ok3
      col3 = sprintf('%14d', cnt3);
    else
      col3 = sprintf('%14s', 'NAO CONV.');
    end

    fprintf('%-34s | %s | %s\n', desc, col2, col3);
  end

  fprintf('%s\n\n', sep);
  fprintf('Tolerancia = %.0e   |   Max. iteracoes = %d\n', tol, N);
  fprintf('Pontos iniciais: x1=a-h, x2=a, x3=a+h  com h=0.5\n\n');

endfunction

% sec2: metodo da secante classico com duas aproximacoes
function [x, cnt, ok] = sec2(f, x1, x2, N, tol)
  ok  = false;
  cnt = 0;

  for cnt = 1:N
    f1 = f(x1);
    f2 = f(x2);

    denom = f2 - f1;
    if abs(denom) < eps   % evita divisao por zero se os pontos derem f igual
      break;
    end

    % formula da secante
    x3 = x2 - f2 * (x2 - x1) / denom;

    if abs(x3 - x2) < tol   % convergiu: a variacao ficou menor que a tolerancia
      ok = true;
      x  = x3;
      return;
    end

    % descarta o ponto mais antigo e avanca
    x1 = x2;
    x2 = x3;
  end

  x = x2;   % retorna o que tiver mesmo que nao tenha convergido
endfunction

% sec3: metodo da parabola com tres aproximacoes (Muller)
function [x, cnt, ok] = sec3(f, x0, x1, x2, N, tol)
  ok  = false;
  cnt = 0;

  for cnt = 1:N
    f0 = f(x0);
    f1 = f(x1);
    f2 = f(x2);

    h0 = x1 - x0;
    h1 = x2 - x1;

    if abs(h0) < eps || abs(h1) < eps   % pontos coincidentes, nao da pra continuar
      break;
    end

    % diferencas divididas pra montar a parabola
    delta0 = (f1 - f0) / h0;
    delta1 = (f2 - f1) / h1;

    a = (delta1 - delta0) / (h1 + h0);
    b = a*h1 + delta1;
    c = f2;

    disc = b^2 - 4*a*c;

    if abs(a) < eps   % coeficiente quadratico zerou, vira uma secante simples
      if abs(b) < eps
        break;
      end
      t = -c / b;
    else
      if disc < 0
        disc = 0; 
      end
      sq = sqrt(disc);

      if abs(b + sq) >= abs(b - sq)
        denom = b + sq;
      else
        denom = b - sq;
      end

      if abs(denom) < eps
        break;
      end

      t = -2*c / denom;
    end

    x3 = x2 + t;

    if abs(x3 - x2) < tol   % convergiu
      ok = true;
      x  = x3;
      return;
    end

    % desloca a janela de tres pontos pra frente
    x0 = x1;
    x1 = x2;
    x2 = x3;
  end

  x = x2;
endfunction
