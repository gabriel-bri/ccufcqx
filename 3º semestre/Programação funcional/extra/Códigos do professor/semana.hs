
data Semana = Domingo | Segunda | Terca | Quarta | Quinta | Sexta | Sabado | Invalido deriving Show

 
 -- whatsday :: Semana -> Int
whatsday 1 = Domingo
whatsday _ = Invalido 
