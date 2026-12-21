#!/usr/bin/env bash
set -euo pipefail

echo "Updating package lists..."
sudo apt update

echo "Upgrading installed packages..."
sudo apt upgrade -y

echo "Installing required packages..."
sudo apt install htop -y

BACKUP="${HOME}/.bashrc.bak"
BASHRC="${HOME}/.bashrc"
MARKER="# >>> corporealsoul PS1 prompt >>>"

echo "Backing up ${BASHRC} to ${BACKUP}..."
cp -f "${BASHRC}" "${BACKUP}"

if grep -qF "${MARKER}" "${BASHRC}"; then
  echo "PS1 block already present in ${BASHRC}; skipping append."
else
  echo "Appending PS1 and DEBUG trap to ${BASHRC}..."
  cat <<'EOF' >> "${BASHRC}"

# >>> corporealsoul PS1 prompt >>>
PS1="\[\e[0;32m\]┌─\[\e[0;34m\][\[\e[0;36m\]\t\[\e[0;34m\]]\[\e[0;32m\]─\[\e[0;34m\][\$?]\[\e[0;32m\]─\[\e[0;34m\][\h]\[\e[0;32m\]─\[\e[0;34m\][\w]\n\[\e[0;32m\]└─▪ \[\e[0;32m\]"
trap 'echo -ne "\e[0m"' DEBUG
# <<< corporealsoul PS1 prompt <<<
EOF
fi

echo "Done. Note: 'source ~/.bashrc' only affects the shell that sources it, so run:"
echo "  source ~/.bashrc"
