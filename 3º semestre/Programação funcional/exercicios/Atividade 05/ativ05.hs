-- atividade 5

--1.  sejam listas de tuplas formadas cada uma por um Float e um char. A função a seguir deve ler listas desse tipo e retornar para um dado caractere de entrada  a soma de seus floats associados. Os caracteres devem ser um deeses: 'abceABCD. caractees inválidos devem retornar zero. Use casamento de padrão.

-- Função auxiliar que valida se o char é permitido
charValido :: Char -> Bool
charValido c = c `elem` "abceABCD"

chip'sum :: [(Char, Float)] -> Char -> Float
chip'sum [] _ = 0.0

chip'sum _ c | not (charValido c) = 0.0

chip'sum ((letra, valor):resto) c
    | letra == c = valor + chip'sum resto c
    | otherwise  =          chip'sum resto c

-- 2. resolva o problema anterior usando folds.
chip'sum' :: [(Char, Float)] -> Char -> Float
chip'sum' [] _ = 0.0
chip'sum' lista c
    | not (charValido c) = 0.0
    | otherwise          = foldl soma 0.0 lista
    where
        -- soma só adiciona ao acumulador se o char da tupla bate
        soma acumulador (letra, valor)
            | letra == c = acumulador + valor
            | otherwise  = acumulador


-- 3. Reproduzie o efeito da função words do prelúdio  usando casamento de padrões e guars.
words' :: String -> [String]
words' [] = []
-- Pula espaços no começo da string
words' (c:cs)
    | c == ' '  = words' cs
    | otherwise = palavra : words' resto
    where
        -- coleta tudo até o próximo espaço
        (palavra, resto) = span (/= ' ') (c:cs)
