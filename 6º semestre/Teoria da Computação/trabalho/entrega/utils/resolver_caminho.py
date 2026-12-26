from pathlib import Path

NOME_PASTA : str = "opcoes_de_funcao"

def resolver_caminho(nome: str) -> Path:
    f"""Resolve o nome de um programa em {NOME_PASTA}."""
        
    nome_arquivo = nome if nome.lower().endswith(".l") else f"{nome}.l"
    return Path(__file__).resolve().parent.parent / NOME_PASTA / nome_arquivo