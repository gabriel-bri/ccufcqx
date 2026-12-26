X = [1 2 3];
Y = [2 9 16];
n = length(X);

% tabela de diferencas divididas
D = zeros(n-1, n-1);
for i = 1:n-1
  D(i,1) = (Y(i+1) - Y(i)) / (X(i+1) - X(i));
end
for j = 2:n-1
  for i = 1:n-j
    D(i,j) = (D(i+1,j-1) - D(i,j-1)) / (X(i+j) - X(i));
  end
end

% coeficientes: Y(1) mais a primeira linha de cada coluna de D
coef = [Y(1), D(1,:)];

% converte de Newton pra forma padrao (que polyval entende)
P = coef(n);
for k = n-1:-1:1
  P = conv(P, [1, -X(k)]);
  P(end) = P(end) + coef(k);
end

fprintf('Coeficientes do polinomio (grau decrescente):\n');
disp(P);

% plota a curva e os pontos originais
N  = 100;
xx = linspace(X(1), X(n), N);
yy = polyval(P, xx);
plot(xx, yy);
hold on;
plot(X, Y, 'k.');   % pontos em preto pra conferir se a curva passa por eles

title('Interpolacao de Newton - Diferencas Divididas'); % Dessa linha para baixo mudei apenas para ficar melhor a visualizacao
xlabel('x');
ylabel('y');
legend('Polinomio interpolador', 'Pontos dados');
grid on;
pause;   % segura o grafico aberto ate apertar Enter
