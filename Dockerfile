FROM ubuntu:22.04

# Install dependencies and Tailscale
RUN apt update && \
    apt install -y curl wget python3 ca-certificates tzdata && \
    curl -fsSL https://tailscale.com/install.sh | sh && \
    apt clean && rm -rf /var/lib/apt/lists/*

# Create dummy web content to keep the Render service alive
WORKDIR /app
RUN echo "Tailscale is running..." > index.html

# Render requires at least one open port to keep the service alive
EXPOSE 8080

# Start dummy HTTP server, tailscaled, and keep container alive
CMD python3 -m http.server 8080 & \
    tailscaled --tun=userspace-networking --socks5-server=localhost:1055 & \
    sleep 3 && \
    tailscale up --authkey=tskey-auth-kGnMeXyQoF11CNTRL-5SZeFT9ccQ8PUQ41rmBKR8vLcinaZAtXS --ssh --hostname=render-server && \
    tailscale ip -4 && \
    while true; do echo "alive && $(date)"; sleep 300; done
