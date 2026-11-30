#!/bin/bash

# Set non-interactive for timezone
export DEBIAN_FRONTEND=noninteractive
ln -fs /usr/share/zoneinfo/Asia/Kathmandu /etc/localtime
dpkg-reconfigure -f noninteractive tzdata

# Install curl and Tailscale
apt-get update
apt-get install -y curl
curl -fsSL https://tailscale.com/install.sh | sh

# Start tailscaled in background (userspace mode works in containers/VMs without TUN)
tailscaled --tun=userspace-networking --socks5-server=localhost:1055 &
sleep 3

# Connect to Tailscale
tailscale up --authkey=tskey-auth-kxdWjCjVbQ11CNTRL-BqnbrCYxtxhqRjGbGpUNyhZo6Pftzqwui --ssh

# Print Tailscale IP and SSH info
echo 'Tailscale IPv4:'
tailscale ip -4
echo 'SSH access (desde otro equipo en tu red Tailscale):'
echo "ssh root@$(tailscale ip -4)"

# Keep container/session alive
while true; do
    echo "alive && $(date)"
    sleep 300
done
