
import System.IO
import System.Environment

main = do  
  args <- getArgs
  let myfile = args !! 0
  --h <- openFile myfile ReadMode
  -- content <- hGetContents  h
  
  -- putStrLn content
  -- hClose h
  
  content <- readFile myfile
  putStr content
  
  let lns= lines content   



  return () 
