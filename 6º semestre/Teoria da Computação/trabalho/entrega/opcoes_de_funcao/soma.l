M <- M + 1
IF M != 0 GOTO A
[A] IF X1 != 0 GOTO B
IF M != 0 GOTO C
[B] Y <- Y + 1
X1 <- X1 - 1
IF M != 0 GOTO A
[C] IF X2 != 0 GOTO D
IF M != 0 GOTO E
[D] Y <- Y + 1
X2 <- X2 - 1
IF M != 0 GOTO C
[E] IF Y != 0 GOTO F
