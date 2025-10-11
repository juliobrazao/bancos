#!/bin/bash
set -e

echo "🛑 Stopping MySQL, MongoDB, File Server and API containers..."

# Stop both services if they exist
(
  cd mysql
  docker compose down -v --remove-orphans || true
)

(
  cd mongodb
  docker compose down -v --remove-orphans || true
)

(
  cd files
  docker compose down -v --remove-orphans || true
)

(
  cd api
  docker compose down -v --remove-orphans || true
)

echo "🧹 Removing dangling images, containers, volumes, and networks..."

# Remove stopped containers
docker container prune -f

# Remove unused images
docker image prune -f

# Remove unused volumes
docker volume prune -f

# Remove unused networks
docker network prune -f

# Optionally remove specific custom network (if created manually)
NETWORK_NAME="arquitetura"
if docker network ls | grep -q "$NETWORK_NAME"; then
  echo "🌐 Removing custom Docker network '$NETWORK_NAME'..."
  docker network rm "$NETWORK_NAME" || true
fi

echo "✅ All database containers, volumes, and networks have been removed!"
docker system df
