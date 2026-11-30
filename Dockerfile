FROM ubuntu:22.04

# Instalar dependencias y sshx mediante el script oficial
RUN apt-get update && apt-get install -y \
    curl \
    python3 \
    ca-certificates \
    && curl -sSf https://sshx.io/get | sh \
    && rm -rf /var/lib/apt/lists/*

# Mantener puerto abierto para Render Web Service
WORKDIR /app
RUN echo "sshx running" > index.html
EXPOSE 8080

# Iniciar servidor HTTP en segundo plano y sshx en primer plano
CMD python3 -m http.server 8080 & sshx
