"""
Módulo model: estruturas de dados compartilhadas da Linguagem L.

Define como um programa L é representado na memória 
(basicamente as classes do nosso sistema, se vc pensar em OO e a ideia é essa mesmo). 
Todos os outrosmódulos (loader, machine, interpreter e snapshot) vão importar daqui.

OBS: Vou estar comentado o máximo possível. Espero que isso ajude o restante da voces galera
"""

from dataclasses import dataclass
from enum import Enum

class TipoInstrucao(Enum):
    """
    Enumeração dos tipos de instrução da Linguagem L
    """
    INCREMENTO = 1
    DECREMENTO = 2
    DESVIO = 3
    
@dataclass(frozen=True) # deixa a instrução imutavel
class Instrucao:
    """
    Classe que representa uma instrução de um programa L.
    """
    
    tipo: TipoInstrucao
    variavel: str
    rotulo: str | None = None
    destino: str | None = None
    
    def __str__(self) -> str:
        """
        Devolve a instrução no formato dela como string. 
        Pode ser usada e provavelmente vai pelo snapshot.
        """
        v = self.variavel
        
        # Monta a string com base no seu tipo
        if self.tipo is TipoInstrucao.INCREMENTO:
            comando = f"{v} <- {v} + 1"
        elif self.tipo is TipoInstrucao.DECREMENTO:
            comando = f"{v} <- {v} - 1"
        else:  # TipoInstrucao.DESVIO
            comando = f"IF {v} != 0 GOTO {self.destino}"
        
        # Caso que se a instrucao tiver rotulo
        if self.rotulo is not None:
            return f"[{self.rotulo}] {comando}"
        
        return comando
    
@dataclass
class Programa:
    """
    Classe que representa um programa L.
    """
    
    instrucoes: list[Instrucao]   # lista de intruções do programa
    rotulos: dict[str, int]       # dicionario de rotulos para indices das instruções  
    variaveis: list[str]          # lista de variáveis do programa  
    
    @property
    def tamanho(self) -> int:
        """Retorna a quantidade de instruções do programa."""
        return len(self.instrucoes)