FROM alpine:3.19
RUN apk add --no-cache python3 py3-pip py3-uvicorn py3-gunicorn bash curl
WORKDIR /app
COPY . /app
# Install requirements if present
RUN if [ -f requirements.txt ]; then pip3 install --no-cache-dir -r requirements.txt; fi
COPY run.sh /app/run.sh
RUN chmod +x /app/run.sh && adduser -D -h /app appuser && chown -R appuser:appuser /app
USER appuser
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=5s --retries=5 CMD curl -fsS http://localhost:8080/health || exit 1
CMD ["/app/run.sh"]
