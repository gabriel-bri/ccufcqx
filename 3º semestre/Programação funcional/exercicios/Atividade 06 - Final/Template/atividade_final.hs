-- Universidade Federal do Ceará
-- Campus de Quixadá
-- Programação Funcional
-- Atividade Avaliativa
-- -- Professor Ricardo Reis, 2026-1[[

-- nome
nome = ""

-- matricula
matricula = ""

-- Considere uma sequência de inteiros x   de modo que cada valor posterior a ele  vale x/2 se x é par e (3x+1 ) / 2 do contrário. Dado um valor inicial para x conjectura-se que a sequência termine sempre em 1. Exemplos,

-- 4 2 1 
-- 5 8 4 2 1
-- 7 11 17 26 13 20 10 5 8 4 2 1 
-- 12 6 3 5 8 4 2 1
-- 1
 
 -- 1
 --  Dado um  valor n inicial para x então implementar,
 
 -- Função  que gera a sequência descrita,  

sequencia :: Int -> [Int]
sequencia n = [] 


-- 2
-- Função que retorna  valor de  n no intervalo [1 . . m],   de modo que a sequência gerada  possui comprimento máximo.
 
 -- comprimento'maximo :: (Num a) =>  a -> a   
comprimento'maximo m= 0


-- Seja o problema de determinação da frequência de caracteres numa string. Implemente,

--3
-- função que conta quantas vezes um caractere ch ocorre numa strint s.

contar :: Char -> String -> Int
contar ch s = 0

-- 4
-- Função que recebe uma string s e retorna a lista de tuplas (ch, f) onde ch é um caractere de s e f o total de vezes que ele ocorre em s. Ganhe um potinho amais se a saída for ordenada por frequêencia f.

frequencia :: String -> [ (Char,Int) ]
frequencia s = [ ('\0', 0) ]
   
