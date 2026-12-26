
isvog ch = elem ch ("aeiou" ++ "AEIOU")
novog s = [x | x<- s, not $ isvog x]
cnt'vog s = length [ 1 |  c <- s, isvog c]
