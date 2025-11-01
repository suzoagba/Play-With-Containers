FROM alpine:3.19
RUN apk add --no-cache postgresql16 postgresql16-client su-exec bash coreutils
ENV PGDATA=/var/lib/postgresql/data
RUN mkdir -p /var/lib/postgresql/data /docker-entrypoint-initdb.d && chown -R postgres:postgres /var/lib/postgresql
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh
EXPOSE 5432
HEALTHCHECK --interval=30s --timeout=5s --retries=5 CMD pg_isready -U ${POSTGRES_USER:-app} || exit 1
CMD ["/usr/local/bin/docker-entrypoint.sh"]
