#!/usr/bin/env bash
set -euo pipefail

echo "==> Removing conflicting container packages (if present)..."
CONFLICTING_PKGS="$(dpkg --get-selections docker.io docker-compose docker-compose-v2 docker-doc docker-buildx podman-docker containerd runc 2>/dev/null | cut -f1 || true)"
if [[ -n "${CONFLICTING_PKGS}" ]]; then
  # shellcheck disable=SC2086
  sudo apt remove -y ${CONFLICTING_PKGS}
else
  echo "No conflicting packages found."
fi

echo "==> Setting up Docker's APT repository..."
sudo apt update
sudo apt install -y ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

echo "==> Updating APT cache with Docker repository..."
sudo apt update

echo "==> Installing Docker Engine and CLI plugins..."
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "==> Validating Docker installation..."
docker --version
docker compose version
