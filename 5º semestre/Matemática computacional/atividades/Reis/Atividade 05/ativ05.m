f  = @(x) exp(x);
ff = @(x) exp(x);   % primitiva de exp(x) e ela mesma

a = 0.0;   % inicio do intervalo
b = 1.0;   % fim do intervalo

integral_exata = ff(b) - ff(a);

n = 6;   % total de intervalos (precisa ser multiplo de 3 pro Simpson 3/8)


% Metodo do Trapezio composto
h = (b - a) / n;
x = linspace(a, b, n+1);   % n+1 pontos, n intervalos
y = f(x);

% formula: h/2 * (y0 + 2*y1 + 2*y2 + ... + 2*y(n-1) + yn)
area_trapezio = h/2 * (y(1) + 2*sum(y(2:end-1)) + y(end));

% Metodo de Simpson 3/8 composto

if mod(n, 3) ~= 0
  error('n precisa ser multiplo de 3 pro Simpson 3/8');
end

h38 = (b - a) / n;
x38 = linspace(a, b, n+1);
y38 = f(x38);

% formula: 3h/8 * (y0 + 3y1 + 3y2 + 2y3 + 3y4 + 3y5 + 2y6 + ... + yn)
soma = y38(1) + y38(end);
for i = 2:n
  if mod(i-1, 3) == 0
    soma = soma + 2*y38(i);   % multiplo de 3: peso 2
  else
    soma = soma + 3*y38(i);   % demais pontos internos: peso 3
  end
end
area_simpson = (3*h38/8) * soma;


% Quadratura de Gauss-Legendre com 3 pontos

% pontos de Gauss no intervalo [-1, 1]
t = [-sqrt(3/5), 0, sqrt(3/5)];

% pesos correspondentes
w = [5/9, 8/9, 5/9];

% mapeia os pontos de [-1,1] pra [a,b]
xg = (b-a)/2 * t + (a+b)/2;

% aplica a quadratura
area_gauss = (b-a)/2 * sum(w .* f(xg));

% tabela comparativa
% erro = 1 - integral_numerica / integral_exata
erro_trapezio = 1 - area_trapezio / integral_exata;
erro_simpson  = 1 - area_simpson  / integral_exata;
erro_gauss    = 1 - area_gauss    / integral_exata;

sep = repmat('-', 1, 60);
fprintf('\n%s\n', sep);
fprintf('%-25s | %12s | %12s\n', 'Metodo', 'Area', 'Erro');
fprintf('%s\n', sep);
fprintf('%-25s | %12.10f | %12.2e\n', 'Trapezio composto',      area_trapezio, erro_trapezio);
fprintf('%-25s | %12.10f | %12.2e\n', 'Simpson 3/8 composto',   area_simpson,  erro_simpson);
fprintf('%-25s | %12.10f | %12.2e\n', 'Gauss-Legendre 3 pontos', area_gauss,   erro_gauss);
fprintf('%s\n', sep);
fprintf('%-25s | %12.10f\n', 'Valor exato', integral_exata);
fprintf('%s\n\n', sep);
