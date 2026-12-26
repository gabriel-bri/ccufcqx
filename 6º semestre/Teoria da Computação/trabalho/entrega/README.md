# Executar um programa

Uso: `./main.py [-h] [-v] programa [X ...]`

```bash
./main.py soma 10 100
./main.py -v soma 10 100
```

Sem `-v`, a execucao imprime somente o valor final de `Y`.


# Ambiente Python com uv

Este projeto utiliza o gerenciador `uv` para instalar o Python, criar o ambiente virtual e gerenciar as dependencias.

## O que e necessario

- Linux
- `curl` para instalar o `uv`
- Python 3.13.3 (o `uv` pode baixa-lo automaticamente)
- Acesso a um terminal

Verifique se o `uv` esta instalado:

```bash
uv --version
```

## Instalar o uv

Na sua distribucao Linux, instale o `uv` com o script oficial:

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

Feche e abra o terminal ou atualize o `PATH` na sessao atual:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

Confirme a instalacao:

```bash
uv --version
```

Para atualizar o `uv` posteriormente:

```bash
uv self update
```

## Configuracao do projeto

Na raiz do projeto, o arquivo `.python-version` fixa o Python 3.13.3 e o arquivo `pyproject.toml` contem as informacoes e dependencias do projeto.

Instale ou selecione a versao do Python e crie o ambiente virtual:

```bash
uv python install 3.13.3
uv sync
```

O `uv sync` cria o diretorio `.venv` quando ele ainda nao existe e instala as dependencias declaradas no `pyproject.toml`.

## Ativar o ambiente virtual

Ative o ambiente no terminal:

```bash
source .venv/bin/activate
```

A confirmacao da ativacao aparece no inicio do prompt, por exemplo:

```text
(trabalho-tc) $
```

Teste o Python e o `pip` do ambiente:

```bash
python --version
python -c "import sys; print(sys.executable)"
```

Para sair do ambiente:

```bash
deactivate
```

Nao e necessario ativar o ambiente para usar o `uv` em todos os comandos: o `uv run python` usa automaticamente o ambiente virtual do projeto.

```bash
uv run python --version
```

## Gerenciar dependencias

Adicionar uma dependencia:

```bash
uv add requests
```

Adicionar uma dependencia usada apenas em desenvolvimento:

```bash
uv add --dev pytest
```

Remover uma dependencia:

```bash
uv remove requests
```

Reinstalar o ambiente a partir do `pyproject.toml`:

```bash
uv sync
```

O projeto atual possui o arquivo `requirements.txt`, mas ele esta vazio. Dependencias novas devem ser adicionadas preferencialmente com `uv add`, que atualiza o `pyproject.toml` e gera o arquivo `uv.lock`.
