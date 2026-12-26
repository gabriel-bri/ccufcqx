

quicksort ls =
if length ls < 2 then
ls
else
x ++ [m] ++ y
where
x= quicksort [x| x<-ls , x<m] y = 
m = ls !! 0
