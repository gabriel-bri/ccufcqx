

% Atividade 04 .

% Carregar listas  X e  Y referentes aos pontos que devem ser interpolados.

X = [1 2 3 ] ; % exemplo
Y = [ 2 9 16 ] ; 
n = length (X) ; % total de pontos interpolados.

% criar tabela D  de diferenças divididas (não inclui X e Y).
D = zeros(n - 1 , n - 1  ) ;  
% D representa a tabela, carregue-a aqui.

% Extrair polinômio P interpolador a partir de D. 
P = [0] ;

 

% plotar

N = 100;
xx = linspace(X(1) , X(n), N)  ;
yy = polyval(P, xx);
plot ( xx, yy ) ;
hold on
plot (X, Y, "k." ); 
