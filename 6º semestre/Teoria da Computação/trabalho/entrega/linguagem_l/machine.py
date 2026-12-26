"""Estado da máquina e semântica das instruções da Linguagem L
"""

from dataclasses import dataclass
from typing import Dict, List

from linguagem_l.model import Instrucao, Programa, TipoInstrucao

@dataclass
class Estado:
    #guarda os valores das variaveis e o numero da proxima instrucao.

    valores: Dict[str, int]
    pc: int = 1

    def valor(self, nome: str) -> int:
        #devolve o valor dela  ou se nao existir devolve 0
        return self.valores.get(nome, 0)

def criar_estado_inicial(programa: Programa, entradas: List[int]) -> Estado:
    """Aqui vai montar o estado inicial da maquina, recebe o programa carregado e 
    a lista de entradas da linha de comando.
    Devolve um Estado com pc = 1, entradas em X1..Xm e o restante em 0.
    """

    valores: Dict[str, int] = {}

    for var in programa.variaveis:
        valores[var] = 0

    for i, entrada in enumerate(entradas, start=1):
        valores[f"X{i}"] = entrada

    # Garante que Y exista mesmo se o programa nao usar Y
    if "Y" not in valores:
        valores["Y"] = 0

    return Estado(valores=valores, pc=1)

def executar_instrucao(
    estado: Estado, instrucao: Instrucao, programa: Programa
) -> int:

    """Executa uma instrução sobre o estado atual e devolve o proximo PC.

    recebe o estado, a instrução atual e o programa (para rotulos e tamanho).
    Nao altera estado.pc diretamente, apenas retorna o numero da proxima linha.
    """
    var = instrucao.variavel

    # Os casos eu tirei do livro, pag 27
    
    if instrucao.tipo == TipoInstrucao.INCREMENTO:
        #caso 1: V <- V + 1
        estado.valores[var] = estado.valor(var) + 1
        return estado.pc + 1

    elif instrucao.tipo == TipoInstrucao.DECREMENTO:
        # caso 2: decremento em 0 mantém 0
        atual = estado.valor(var)
        if atual > 0:
            estado.valores[var] = atual - 1
        else:
            estado.valores[var] = 0
        return estado.pc + 1

    elif instrucao.tipo == TipoInstrucao.DESVIO:
        # caso 4: IF V != 0 GOTO L
        atual = estado.valor(var)
        if atual == 0:
            return estado.pc + 1

        destino = instrucao.destino
        if destino is not None and destino in programa.rotulos:
            return programa.rotulos[destino]

        # Se o rotulo for inexistente (ex: E1) devolve n + 1 para encerrar o programa
        return programa.tamanho + 1

    return estado.pc + 1