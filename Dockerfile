# Smoke fixture 1: Dockerfile path. Tiny stdlib HTTP server, binds 0.0.0.0:$PORT.
FROM python:3.12-slim
WORKDIR /app
COPY server.py .
# Container listens on the port Perco injects via PORT (default 8000).
ENV PORT=8000
CMD ["python", "server.py"]
