
function tabela_mat

%  matriz de funções
% mf = @(x) [f1,f2...fn]

% laço de processamento das funções
% for k = 1: ...
% [x1,cnt1,ok1] = sec2(...
% [x2,dnt2,ok2]=sec3(...

% imprimir saída de função (arranjar tabela
% endfor 
endfunction

function [x,cnt,ok]= sec2(f,x1,x2,N,tol)
% calcula raiz de função pelo método da secante com duas aproximações iniciais x1 e x2.
endfunction

function [x,cnt,ok]= sec3(f,x1,x2,x3,N,tol)
% calcula raiz de função pelo método da parábola secante com três aproximações iniciais x1,x2 e x3.´
endfunction

% f representa a função, x1,x2,x3 as estimativas iniciais, N o total máximo de iterações permitidos, tol a tolerância para convergência.

% na saída x é a raíz procurada, cnt o total de laços executados, ok um booleano que indica se convergiu ou não

% na função tabela mf é um vetor de funções a serem dadas num total de no mínimo dez. Construa a tabela de modo que existam três colunas, a primeira para a função, a segunda para o valor de cnt quando ok é verdadeiro e a terceira para o equivalente com sec3. Siga algum padrão na hora de escolher x1,x2 e x3 para a 
