# Imagem base
FROM python:3.11-slim

# Evita criação de arquivos .pyc
ENV PYTHONDONTWRITEBYTECODE=1

# Garante logs imediatos no terminal
ENV PYTHONUNBUFFERED=1

# Diretório de trabalho dentro do container
WORKDIR /app

# Instala dependências do sistema necessárias para psycopg2
RUN apt-get update \
    && apt-get install -y gcc libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# Copia arquivo de dependências
COPY requirements.txt .

# Atualiza pip
RUN pip install --upgrade pip

# Instala dependências Python
RUN pip install -r requirements.txt

# Copia aplicação para dentro do container
COPY ./app /app

COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh