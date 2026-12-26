M <- M + 1
IF M != 0 GOTO A
[A] IF X1 != 0 GOTO B
IF M != 0 GOTO D
[B] X1 <- X1 - 1
IF X1 != 0 GOTO C
Y <- Y + 1
IF M != 0 GOTO D
[C] X1 <- X1 - 1
IF M != 0 GOTO A