from typing import Callable, List, Optional

from .machine import Estado, criar_estado_inicial, executar_instrucao
from .model import Instrucao, Programa


OnStep = Callable[[int, Optional[Instrucao], Estado], None]


def run(
    programa: Programa,
    entradas: List[int],
    print_snapshot: Optional[OnStep] = None,
) -> int:
    """Executa as instruções até ultrapassar o programa e retorna Y.

    Se ``print_snapshot`` for fornecido, então haverá o snapshot daquele passo.
    """
    estado = criar_estado_inicial(programa, entradas)

    if print_snapshot is not None:
        print_snapshot(0, None, estado)

    while estado.pc <= programa.tamanho:
        pc_atual = estado.pc
        instrucao = programa.instrucoes[pc_atual - 1]
        estado.pc = executar_instrucao(estado, instrucao, programa)

        if print_snapshot is not None:
            print_snapshot(pc_atual, instrucao, estado)

    return estado.valor("Y")
