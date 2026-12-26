
-- Fundir dois vetores ordenados num vetor ordenado maior.
-- use casamento de padrões.
-- não use meios externos de ordenação.
-- use recursão.
merge :: (Ord a) => [a] -> [a] -> [a]
merge u v = mergeAux u v                 
  where
    mergeAux [] v = v                    
    mergeAux u [] = u                    
    mergeAux (x:xs) (y:ys)
      | x <= y    = x : mergeAux xs (y:ys)
      | otherwise = y : mergeAux (x:xs) ys

-- implemente mergesort para 
-- ordenação do vetor u.
--   Use a função anterior.
mergesort :: (Ord a) => [a] -> [a]
mergesort u = mergesortAux u
  where
    mergesortAux []  = []
    mergesortAux [x] = [x]
    mergesortAux u'  = merge (mergesortAux left) (mergesortAux right)
      where
        n = length u' `div` 2
        left  = take n u'
        right = drop n u'

-- usando fold implementar função que retorne 
-- a série de Fibonacci com n elementos.
fibo'list :: Int -> [Int]
fibo'list m = map fst (foldl passo [(0,1)] [2..m])
    where
        passo acc _ = acc ++ [(b, a+b)]
            where
                (a, b) = last acc