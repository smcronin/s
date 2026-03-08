#!/bin/bash
# Quick server setup — gets Tailscale + SSH ready for remote admin
# Usage: curl -sL bit.ly/YOURLINK | bash

set -e

echo "=== Installing Tailscale ==="
curl -fsSL https://tailscale.com/install.sh | sh

echo ""
echo "=== Enabling SSH ==="
sudo systemctl enable --now ssh 2>/dev/null || sudo apt install -y openssh-server && sudo systemctl enable --now ssh

echo ""
echo "=== Adding Seth's SSH key ==="
mkdir -p ~/.ssh && chmod 700 ~/.ssh
echo "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPoLUSpBEUibiXvaAvUzqrXijIYVX0GwNZZ4O7TWp7gk seth-admin@seth-frix" >> ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys

echo ""
echo "=== Passwordless sudo ==="
echo "$USER ALL=(ALL) NOPASSWD: ALL" | sudo tee /etc/sudoers.d/$USER > /dev/null

echo ""
echo "=== Joining Tailscale ==="
sudo tailscale up

echo ""
echo "=== DONE ==="
echo "Hostname: $(hostname)"
echo "User: $USER"
echo "Tell Seth: ssh $USER@$(hostname)"
