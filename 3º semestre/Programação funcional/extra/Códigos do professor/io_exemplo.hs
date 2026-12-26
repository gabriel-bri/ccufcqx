

main = do
          putStr " valor 1: "
          sx <- getLine

          putStr "Valor 2: "
          sy <- getLine
          let  x = read sx :: Int
               y = read sy :: Int
               soma = x + y
               ss = show soma 
          putStrLn ss
          return ()
