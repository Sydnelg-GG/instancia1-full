#!/bin/bash
set -e
echo "Instalando Docker..."
curl -fsSL https://get.docker.com | sudo bash
sudo apt update
sudo apt install -y docker-compose-plugin
echo "Añadiendo usuario al grupo docker..."
sudo usermod -aG docker $USER
echo "Instalación completa. Ejecuta: newgrp docker o cierra sesión y vuelve a entrar."
