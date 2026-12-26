function res = ativ01(C, f, approx, n, tol)
  % Obtém o número de linhas e colunas da matriz de coeficientes
  [linhas, colunas] = size(C);

  % Verifica se a matriz é quadrada e se o vetor f tem tamanho compatível.
  % Caso contrário, o sistema não pode ser resolvido, retorna vazio.
  if linhas ~= colunas || linhas ~= length(f)
    res = [];
    return;
  end

  % Tamanho do sistema (número de equações/incógnitas)
  tamanho = linhas;

  % Garante que a aproximação inicial seja um vetor coluna
  x_atual = approx(:);

  % Loop principal: executa até n iterações
  for iteracao = 1:n
    % Vetor que armazenará a nova aproximação calculada nesta iteração
    x_novo = zeros(tamanho, 1);

    % Percorre cada equação do sistema para calcular a nova estimativa
    % de cada incógnita com base nos valores da iteração anterior (Jacobi)
    for i = 1:tamanho

      % O método de Jacobi exige que o elemento diagonal não seja zero,
      % pois ele é usado como divisor. Se for zero, não é possível continuar.
      if C(i, i) == 0
        res = [];
        return;
      end

      % Calcula a nova estimativa para a incógnita x(i):
      % Isola x(i) na equação i, usando os valores de x_atual para os demais termos.
      % O truque matricial "C(i,:)*x_atual" multiplica toda a linha i por x_atual,
      % depois somamos C(i,i)*x_atual(i) para "devolver" o termo diagonal
      % (que não deve ser subtraído, pois estamos isolando ele).
      soma = f(i) - C(i, :) * x_atual + C(i, i) * x_atual(i);
      x_novo(i) = soma / C(i, i);
    end

    % Critério de parada: norma do máximo entre a nova e a antiga aproximação.
    % Se a maior diferença entre as componentes for menor que a tolerância,
    % considera-se que o método convergiu e retorna a solução encontrada.
    if max(abs(x_novo - x_atual)) < tol
      res = x_novo;
      return;
    end

    % Atualiza x_atual para a próxima iteração
    x_atual = x_novo;
  end

  % Se atingiu o número máximo de iterações sem convergir,
  % retorna a última aproximação calculada
  res = x_atual;
endfunction,