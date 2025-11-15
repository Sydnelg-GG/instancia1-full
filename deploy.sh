#!/bin/bash
set -e

# Cargar .env si existe
if [ -f .env ]; then
  export $(grep -v '^#' .env | xargs)
fi

# Detectar IP pública si PUBLIC_IP no está definida
if [ -z "${PUBLIC_IP}" ]; then
  echo "Detectando IP pública..."
  PUBLIC_IP=$(curl -s https://ifconfig.me || curl -s https://ipinfo.io/ip || true)
  if [ -z "$PUBLIC_IP" ]; then
    echo "No pude detectar IP pública automáticamente. Define PUBLIC_IP en .env o exportala antes de ejecutar."
    exit 1
  fi
  export PUBLIC_IP
  echo "PUBLIC_IP detectada: $PUBLIC_IP"
fi

# Asegurarse de que docker puede usarse sin sudo
if ! docker ps >/dev/null 2>&1; then
  echo "Nota: el usuario actual no puede acceder al socket docker. Ejecuta: newgrp docker o vuelve a loguearte."
fi

docker compose down || true
docker compose build --no-cache
docker compose up -d

echo "Despliegue iniciado. Revisa con: docker ps"
