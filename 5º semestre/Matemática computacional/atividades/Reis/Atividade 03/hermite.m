function res = hermite(X, Y, M, S, x)
  nos = [];
  for i = 1:length(X)
    nos(end+1) = X(i);
    if S(i) == 1
      nos(end+1) = X(i);   % duplica o no pra poder usar a derivada
    end
  end

  n = length(nos);

  % monta a tabela de diferencas divididas
  tabela = zeros(n, n);
  idx = 1;
  for i = 1:length(X)
    tabela(idx, 1) = Y(i);
    idx = idx + 1;
    if S(i) == 1
      tabela(idx, 1) = Y(i);   % no duplicado tem o mesmo valor de f
      idx = idx + 1;
    end
  end

  % preenche o restante da tabela coluna por coluna
  for j = 2:n
    for i = j:n
      xi  = nos(i);
      xij = nos(i - j + 1);

      if abs(xi - xij) < eps
        k = encontra_indice(xij, X);
        tabela(i, j) = M(k);
      else
        % diferenca dividida normal
        tabela(i, j) = (tabela(i, j-1) - tabela(i-1, j-1)) / (xi - xij);
      end
    end
  end

  % os coeficientes do polinomio sao a diagonal principal da tabela
  coef = diag(tabela);

  % avalia o polinomio de Newton nos coeficientes encontrados
  res = coef(n);
  for i = n-1:-1:1
    res = res * (x - nos(i)) + coef(i);
  end

endfunction


% acha o indice do valor v dentro do vetor V
function k = encontra_indice(v, V)
  k = 1;
  for i = 1:length(V)
    if abs(V(i) - v) < eps
      k = i;
      return;
    end
  end
endfunction
