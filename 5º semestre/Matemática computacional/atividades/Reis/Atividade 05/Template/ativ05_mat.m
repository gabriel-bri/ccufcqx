
% integrar função 
 
f =  @ ( x ) exp(x); 

ff = @( x ) exp(x) ; % integral exata

a = 0.;0; % início do intervalo
b = 1.0; % fim do intervalo

integral_exata = ff(b)-ff(a);

; % Total  de intervalos da integração simples 

% integrar f aqui pelo método do trapézio 
area_trapezio = 0; % implemente aqui

 % Integrar f aqui pelo método de simpsom 3/8
area_simpson = 0; % implemente aqui   

% área pelo método da quadratura de gauss legendre
area_gauss = 0.0; % implemente aqui a quadratura com três pontos 

% imprima na tela os valones do erro
% erro dado por 1-integral_numérica / integral_exata
% construa tabela comparativa 
