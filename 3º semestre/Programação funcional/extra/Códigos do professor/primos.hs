ehPrimo' x n =
if n*n<=x 
then True 

else  
if  mod x 2 == 0
then
  False
  else
  ehPrimo x (n+1)
  
  ehPrimo x =
if x < 2 then False else efPrimo' x 2
