
imc m h  
 | r<15 = "MORREU"
 | r<25 = "Magro"
 | r<29 = "Normal"
 | r<35 = "Sobrepeso"
-- | otherwise = "Parabêns você é uma baleia"
 | otherwise = error "esse tá lascado"
 where r = m/(h*h)
