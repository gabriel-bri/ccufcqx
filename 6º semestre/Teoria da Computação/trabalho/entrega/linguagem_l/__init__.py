"""
Pacote Linguagem linguagem_l: interpretador da Linguagem L

A linguagem L, conforme definida no Livro e na descrição do trabalho,
possui apenas 3 instruções:
    V <- V + 1
    V <- V - 1
    IF V != 0 GOTO L
    
Módulos do pacote:
    model.py            estrutura de dados compartilhada
    loader.py           leitura do arquivo .l
    machine.py          estado da máquina e semantica das intruções
    interpreter.py      laço de execução do programa
    snapshot.py         print da opção -v

"""