

max' [] = error "lista vazia"
max' [a] = a
max' (a:ls) = max a (max' ls) 


inv  [] = []
inv [a] = [a] 
inv (a:ls) = (inv ls) ++ [a]

head' []= error "lista vazia"















head' (a:_) = a

tail' (a:ls) = ls

last 
