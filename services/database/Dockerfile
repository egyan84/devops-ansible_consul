FROM postgres:13-alpine

COPY init.sql /docker-entrypoint-initdb.d/

HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD pg_isready -U postgres -d postgres

EXPOSE 5432
