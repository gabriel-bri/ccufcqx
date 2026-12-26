"""
Módulo loader: carregador de programas da Linguagem L.

Lê um arquivo-fonte .l e monta um objeto Programa (que eu definido em
model.py) com a lista de instruções, a tabela de rótulos e a lista
de variáveis.

Formato aceito: Assim como o professor falou, iremos assumir que o programa
no arquivo .l está escrito correto.

OBS: Leiam os comentarios fellas
"""

from .model import Instrucao, Programa, TipoInstrucao

def normalizar_nome(nome: str) -> str:
    """
    Coloca o índice 1 em nomes que vierem sem índice.

    Conforme vimos nas aulas, o índice 1 pode ser omitido: X é o mesmo que
    X1, Z é o mesmo que Z1, e etc. Vamos tratar esse caso aqui e normalizar 
    tudo para um padrão so.

    Exemplos: "X" -> "X1", "B" -> "B1", "Y" -> "Y"
    """
    if len(nome) == 1 and nome != "Y":
        return nome + "1"
    
    return nome


def separar_rotulo(linha: str) -> tuple[str | None, str]:
    """
    Separa o rótulo que pode ter do resto da instrução.
    
    A ideia é:
    "[B] X <- X - 1" -> ("B1", "X <- X - 1")
    "Y <- Y + 1"     -> (None, "Y <- Y + 1")
    """
    if linha.startswith("["):
        rotulo, comando = linha[1:].split("]", 1)
        return normalizar_nome(rotulo.strip()), comando.strip()
    
    return None, linha


def interpretar_comando(comando: str) -> tuple[TipoInstrucao, str, str | None]:
    """
    Descobre qual dos três comandos é, qual a variável e se for o desvio, qual o rótulo de destino.

    A ideia é dizer o seguinte:
    "IF X != 0 GOTO A" -> (DESVIO, "X1", "A1")
    "Y <- Y + 1"       -> (INCREMENTO, "Y", None)
    "Z2 <- Z2 - 1"     -> (DECREMENTO, "Z2", None)
    """
    # Aproveitei para remover todos os espaços pra fica mais facil minha vida
    texto = "".join(comando.split())

    # Desvio condicional: "IFX1!=0GOTOA1"
    if texto.startswith("IF"):
        variavel = texto[2:texto.index("!=")]          # entre "IF" e "!="
        destino = texto[texto.index("GOTO") + 4:]      # tudo depois de "GOTO"
        return TipoInstrucao.DESVIO, normalizar_nome(variavel), normalizar_nome(destino)

    # Incremento ou decremento: "X1<-X1+1" ou "X1<-X1-1"
    # A variável é o que vem antes da seta "<-"
    variavel = normalizar_nome(texto.split("<-")[0])

    if texto.endswith("+1"):
        return TipoInstrucao.INCREMENTO, variavel, None

    # Se não é desvio nem incremento, obviamente é decremento (-1)
    return TipoInstrucao.DECREMENTO, variavel, None


def load_program(caminho: str) -> Programa:
    """
    Lê o arquivo .l passado e retorna o progrma correspondente.

    - As instruções são numeradas de 1 a n, como no livro.
    - A tabela de rótulos guarda, para cada rótulo, o número da
      primeira instrução que o tem.
      (obs: se duas intrução tem o mesmo rotulo, só a primeira entra na tabela e 
      portanto o programa vai pular pra primeira ocorrência. 
      Mas por que disso? Eu decide assim e o programa quem ta fazendo é eu ).
    - Só os rótulos das linhas entram na tabela; os destinos dos GOTO
      não entram (um destino que não existe faz o programa parar).
    - A lista de variáveis segue a ordem em que elas aparecem.
    """
    instrucoes: list[Instrucao] = []
    rotulos: dict[str, int] = {}
    variaveis: list[str] = []

    with open(caminho, encoding="utf-8") as arquivo:
        for linha_original in arquivo:
            linha = linha_original.strip().upper() # remover espaços em branco e converter para maiúsculas (vamos padronizar né)

            # tratamento de linha em branco, espero que não tenha, pls
            if not linha:
                continue

            rotulo, comando = separar_rotulo(linha)
            tipo, variavel, destino = interpretar_comando(comando)

            instrucoes.append(
                Instrucao(tipo=tipo, variavel=variavel, rotulo=rotulo, destino=destino)
            )

            # numero da instrução que acabou de entrar (de 1 a n)
            numero = len(instrucoes)

            # rotulo repetido: só a primeira ocorrência entra na tabela, conforme eu defini na docstring acima (LEIA)
            if rotulo is not None and rotulo not in rotulos:
                rotulos[rotulo] = numero

            # guarda cada variável uma única vez, na ordem de aparição
            if variavel not in variaveis:
                variaveis.append(variavel)

    return Programa(instrucoes, rotulos, variaveis)