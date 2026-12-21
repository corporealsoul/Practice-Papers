#!/usr/bin/env bash
set -euo pipefail

echo "==> Removing conflicting container packages (if installed)..."
CONFLICTING_PKGS="$(dpkg-query -W -f='${Package}\t${Status}\n' \
  docker.io docker-compose docker-compose-v2 docker-doc docker-buildx podman-docker containerd runc 2>/dev/null \
  | awk '$2 == "install" && $3 == "installed" { print $1 }' || true)"

if [[ -n "${CONFLICTING_PKGS}" ]]; then
  # shellcheck disable=SC2086
  sudo apt remove -y ${CONFLICTING_PKGS}
else
  echo "No conflicting packages installed."
fi

echo "==> Setting up Docker's APT repository..."
sudo apt update
sudo apt install -y ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

SUITE="$(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")"
ARCH="$(dpkg --print-architecture)"

sudo tee /etc/apt/sources.list.d/docker.sources >/dev/null <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: ${SUITE}
Components: stable
Architectures: ${ARCH}
Signed-By: /etc/apt/keyrings/docker.asc
EOF

echo "==> Updating APT cache with Docker repository..."
sudo apt update

echo "==> Installing Docker Engine and CLI plugins..."
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "==> Adding current user to docker group..."
sudo usermod -aG docker "${USER}"

echo "==> Validating Docker installation..."
docker --version
docker compose version
echo "Re-login or run 'wsl --shutdown' (if on WSL2) before running docker without sudo."