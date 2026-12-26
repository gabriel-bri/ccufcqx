-- atividade 01

-- (1) criar função que dado um número inteiro gere sua fatoração na forma de uma lista de duplas. Por exemplo,
-- 72 = 2^3  .  3^2
-- de onde a lista deve ser,
-- [(2,3),  , (3,2)]
-- construa função com o cabeçalho,
fprimos :: Int -> [(Int,Int)]
fprimos n = fatorar n 2
  where
    fim 1 _ = []  -- acabou

    fatorar n divisor
      | n `mod` divisor == 0 = (divisor, quantidade n divisor) : fatorar (removerFator n divisor) (divisor + 1)
      | otherwise = fatorar n (divisor + 1)

    quantidade n divisor
      | n `mod` divisor /= 0 = 0
      | otherwise = 1 + quantidade (n `div` divisor) divisor

    removerFator n divisor
      | n `mod` divisor /= 0 = n
      | otherwise = removerFator (n `div` divisor) divisor

-- (2) Seja uma strings s da qual se deseja construir a lista das frequências dos CARACTERES. Cada frequência é uma dupla formada pelo caractere e o total de vezes que ele acontece. Por exemplo,
-- s = "aaabb222"
-- deve gerar a lista,
-- [('a',3), ('b',2), ('2',3)] 
-- construa função com o cabeçalho,
freq s = qtdOcorrencias s 

-- Funcao auxiliar para resolver a questao 2
qtdOcorrencias :: (Eq a) => [a] -> [(a, Int)]
qtdOcorrencias [] = []
qtdOcorrencias (x : xs) = (x, length (filter (== x) (x : xs))) : qtdOcorrencias (filter (/= x) xs)
