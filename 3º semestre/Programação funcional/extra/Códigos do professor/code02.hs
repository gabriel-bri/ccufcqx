subst ls  k ch = antes ++[ch] ++depois
   where antes = take k ls
         depois  = drop k ls
