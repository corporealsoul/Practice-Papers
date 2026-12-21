#!/usr/bin/env bash
set -euo pipefail

SRC_LAB="/mnt/d/GITRepos/Practice-Papers/Ansible/ansible-lab"
DEST_HOME="${HOME}"

echo "==> Updating and upgrading APT packages..."
sudo apt update && sudo apt upgrade -y

echo "==> Installing Ansible via APT..."
sudo apt install ansible -y

echo "==> Validating Ansible installation..."
ansible --version
ansible-galaxy collection list

echo "==> Copying ansible-lab to ${DEST_HOME}..."
cd "${DEST_HOME}"
cp -r "${SRC_LAB}" .

echo "Done! Lab copied to ${DEST_HOME}/ansible-lab."