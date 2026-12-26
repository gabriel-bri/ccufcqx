# Módulo snapshot: impressão passo a passo (opção -v).

from typing import TYPE_CHECKING, Callable, List, Optional, Tuple

if TYPE_CHECKING:
    from linguagem_l.machine import Estado
    from linguagem_l.model import Instrucao, Programa

TEXTO_INICIAL = "(estado inicial)"
LARGURA_MINIMA_VARIAVEL = 4

def ordernarVariaveis(nomes: List[str]) -> List[str]:
    """Ordena as variáveis: X, depois Z, depois Y.
       Recebe: ["Y", "X2", "X1"].
       Devolve: ["X1", "X2", "Y"].
    """

    def chave(nome: str) -> Tuple[int, int]:
        if nome == "Y":
            return (2, 0)

        numero = int(nome[1:])

        if nome[0] == "X":
            return (0, numero)
        else:
            return (1, numero)

    return sorted(nomes, key=chave)


def imprimirSnapshot(programa: "Programa") -> Callable[[int, Optional["Instrucao"], "Estado"], None]:

    # Guardadas durante a execução
    passo = 0
    colunas = []
    larguras = []

    # Tamanho das colunas da tabela
    largura_passo = len("Passo")
    largura_no = max(len("Nº"), len(str(programa.tamanho)))
    largura_instrucao = len(TEXTO_INICIAL)

    for instrucao in programa.instrucoes:
        if len(str(instrucao)) > largura_instrucao:
            largura_instrucao = len(str(instrucao))

    largura_prox = len("Próx. PC")

    def montarLinha(celulas: List[str]) -> str:
        """Junta as células de uma linha com ' | ' entre elas.
            Recebe: lista de textos, um por coluna.
            Devolve: a linha pronta para imprimir.
        """
        return " | ".join(celulas)

    def imprimirCabecalho():
        celulas = [
            f"{'Passo':>{largura_passo}}",
            f"{'Nº':>{largura_no}}",
            f"{'Instrução':<{largura_instrucao}}",
        ]

        for nome, largura in zip(colunas, larguras):
            celulas.append(f"{nome:>{largura}}")

        celulas.append(f"{'Próx. PC':<{largura_prox}}")

        print(montarLinha(celulas))

        # Linha que separa o cabeçalho dos dados
        tamanhos = [len(c) for c in celulas]
        partes = []

        for k, tamanho in enumerate(tamanhos):
            if k == 0 or k == len(tamanhos) - 1:
                extra = 1
            else:
                extra = 2

            partes.append("-" * (tamanho + extra))

        print("+".join(partes))

    def imprimir(pc: int, instrucao: Optional["Instrucao"], estado: "Estado"):
        nonlocal passo, colunas, larguras

        # Cabeçalho da tabela
        if pc == 0 and instrucao is None:
            colunas = ordernarVariaveis(list(estado.valores))

            larguras = []
            for nome in colunas:
                tamanho = max(
                    len(nome),
                    LARGURA_MINIMA_VARIAVEL,
                    len(str(estado.valor(nome)))
                )
                larguras.append(tamanho)

            imprimirCabecalho()

            texto_no = "-"
            texto_instrucao = TEXTO_INICIAL

        else:
            texto_no = str(pc)
            texto_instrucao = str(instrucao)

        # Verifica se o programa já terminou
        if estado.pc > programa.tamanho:
            texto_prox = "FIM"
        else:
            texto_prox = str(estado.pc)

        celulas = [
            f"{passo:>{largura_passo}}",
            f"{texto_no:>{largura_no}}",
            f"{texto_instrucao:<{largura_instrucao}}",
        ]

        # Valores das variáveis na tabela
        for nome, largura in zip(colunas, larguras):
            celulas.append(f"{estado.valor(nome):>{largura}}")

        celulas.append(f"{texto_prox:<{largura_prox}}")

        print(montarLinha(celulas))

        passo += 1

    return imprimir

snapshot = imprimirSnapshot