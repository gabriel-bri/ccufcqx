
 sls [] = 0
 sls [a] = a
 sls (x:ls) = x + sls ls
