-- atividade 5

--1.  sejam listas de tuplas formadas cada uma por um Float e um char. A função a seguir deve ler listas desse tipo e retornar para um dado caractere de entrada  a soma de seus floats associados. Os caracteres devem ser um deeses: 'abceABCD. caractees inválidos devem retornar zero. Use casamento de padrão.

chip'sum ::  [(Char, Float)] -> Char -> Float
chip'sum []  _ = 0.0


-- 2. resolva o problema anterior usando folds.

chip'sum' ::  [(Char, Float)] -> Char -> Float
chip'sum' []  _ = 0.0

-- 3. Reproduzie o efeito da função words do prelúdio  usando casamento de padrões e guars.

words' :: String -> [String]
words' _ = [] 
