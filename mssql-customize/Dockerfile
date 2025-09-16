FROM mcr.microsoft.com/mssql/server:$VERSION-latest

USER root

COPY entrypoint.sh /entrypoint.sh
COPY init.sql /db/init.sql

RUN chmod +x /entrypoint.sh

USER mssql

ENTRYPOINT ["/bin/bash", "/entrypoint.sh"]