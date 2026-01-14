FROM mcr.microsoft.com/mssql/server:2022-latest

USER root

# Create a config directory
RUN mkdir -p /usr/config
WORKDIR /usr/config

# Bundle config source
COPY mssql/. .

# Grant permissions for to our scripts to be executable
RUN chmod +x ./entrypoint.sh
RUN chmod +x ./configure-db.sh

# Volvemos a establecer el usuario mssql.
USER mssql

ENTRYPOINT ["./entrypoint.sh"]