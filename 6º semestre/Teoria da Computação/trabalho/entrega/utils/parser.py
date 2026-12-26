import argparse

from .resolver_caminho import NOME_PASTA

def criar_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description="Executa um programa escrito na Linguagem L."
    )
    parser.add_argument(
        "-v",
        dest="verbose",
        action="store_true",
        help="mostra o estado das variáveis durante a execução",
    )
    parser.add_argument(
        "programa",
        help=f"caminho para um arquivo .l presente em /{NOME_PASTA}",
    )
    parser.add_argument(
        "entradas",
        nargs="*",
        type=int,
        metavar="X",
        help="valores de entrada para X1, X2,..., Xn.",
    )
    return parser