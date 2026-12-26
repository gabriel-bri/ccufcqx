#!/usr/bin/env python3

import sys

from linguagem_l.interpreter import run
from linguagem_l.loader import load_program
from linguagem_l.model import Programa

from utils.resolver_caminho import resolver_caminho
from utils.snapshot import snapshot
from utils.parser import criar_parser


def main() -> None:
    """Execução do programa L."""
    parser = criar_parser()
    argumentos = parser.parse_args()
    caminho = resolver_caminho(argumentos.programa)

    if not caminho.is_file():
        parser.error(f"programa não encontrado: {caminho}")

    programa: Programa = load_program(str(caminho))
    print_snapshot = snapshot(programa) if argumentos.verbose else None

    try:
        resultado = run(programa, argumentos.entradas, print_snapshot)
        print(f"Y = {resultado}")
    except KeyboardInterrupt:
        print(
            "Execução interrompida pelo usuário "
            "(para esta entrada o programa pode não parar).",
            file=sys.stderr,
        )


if __name__ == "__main__":
    main()
