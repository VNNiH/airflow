# Use a mesma imagem base que está no seu docker-compose.yaml
FROM apache/airflow:2.8.0

# Mude para o usuário root para poder instalar pacotes de sistema
USER root

# Instala as dependências do sistema necessárias para o driver ODBC do SQL Server
RUN apt-get update && \
    apt-get install -y gnupg2 curl apt-transport-https && \
    curl https://packages.microsoft.com/keys/microsoft.asc | apt-key add - && \
    curl https://packages.microsoft.com/config/debian/11/prod.list > /etc/apt/sources.list.d/mssql-release.list && \
    apt-get update && \
    ACCEPT_EULA=Y apt-get install -y msodbcsql18

# Mude de volta para o usuário airflow padrão
USER airflow

# Instala o provider do Airflow para MS SQL Server via pip
RUN pip install --no-cache-dir apache-airflow-providers-microsoft-mssql
