-- Universidade Federal do Ceará
-- Campus de Quixadá
-- Programaçãop Funcional
-- Atividade 01
-- Professor Ricardo Reis

-- função 01: transformar inteiro na lista de seus dígitos 
digs:: Int -> [Int]
digs n
  | n < 10 = [n]
  | otherwise = digs (div n 10) ++ [mod n 10]

-- exemplo
-- digs 123
-- [1,2,3]

-- função 02: somar os módulos das entradas de uma lista de inteiros
sabs :: [Int] -> Int
sabs ls = sum (map abs ls)

-- função 3: retornar o maior valor absoluto  de uma lista de inteiros.
maximum' :: [Int] -> Int
maximum' ls = maximum(map abs ls)


-- função 4: retorna a frequência de um caractere numa string
freq:: String -> Char  -> Int 
freq s ch = length( filter(== ch) s)
  