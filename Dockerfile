FROM postgres:17 AS db

COPY db_setup.sql /docker-entrypoint-initdb.d
