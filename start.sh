#!/bin/bash
set -e  # Stop script if any command fails

NETWORK_NAME="arquitetura"

echo "🔍 Checking if Docker network '$NETWORK_NAME' exists..."
if ! docker network ls | grep -q "$NETWORK_NAME"; then
  echo "🌐 Creating Docker network '$NETWORK_NAME'..."
  docker network create "$NETWORK_NAME"
else
  echo "✅ Docker network '$NETWORK_NAME' already exists."
fi

echo "🐬 Starting MySQL service..."
(
  cd mysql
  docker compose up -d --build
)

echo "🍃 Starting MongoDB service..."
(
  cd mongodb
  docker compose up -d --build
)

echo "🧩 Starting JSON Server service..."
(
  cd api
  docker compose up -d --build
)

echo "🗄️ Starting MinIO file server service..."
(
  cd files
  docker compose up -d --build
)

echo "🚀 All services are up and running!"
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
