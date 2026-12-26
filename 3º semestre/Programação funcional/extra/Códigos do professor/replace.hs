join [] _ = []
join [a] _   = [a]
join(a:ls) w = [a] ++ [w] ++ (join ls w) 

extract s j n 
 | j+n-1< m = [ s !! k | k <- [j..j+n-1] ]
 | otherwise = [ s!!k|k<-[j..m-1]] 
  where m = length s
  
  
  
  indexlist ls w = [k|k<- [0..(lenght s)-1,extract s k lenght w == w]c 
