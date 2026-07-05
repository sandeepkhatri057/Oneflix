#!/bin/bash

# Exit on error
set -e

echo "🚀 Initializing OneFlix Stack Setup..."

# 1. Create core directories
echo "📁 Building directory structure..."
mkdir -p media/downloads media/movies media/tv
mkdir -p appdata/jellyfin appdata/qbittorrent appdata/sonarr appdata/radarr appdata/seerr

# 2. Check if .env exists, if not create it dynamically with host UID/GID
if [ ! -f .env ]; then
    echo "📄 Creating default .env configuration file..."
    echo "PUID=$(id -u)" > .env
    echo "PGID=$(id -g)" >> .env
    echo "TZ=Etc/UTC" >> .env
    echo "✅ .env file created with PUID=$(id -u) and PGID=$(id -g)"
else
    echo "ℹ️ .env file already exists. Skipping creation."
fi

# 3. Set explicit permissions for the current user environment
echo "🔒 Fixing local permissions to prevent Docker lockouts..."
sudo chown -R $(id -u):$(id -g) appdata media
sudo chmod -R 755 appdata media

# 4. Spin up the stack
echo "🐳 Spinning up containers via Docker Compose..."
docker compose up -d

echo ""
echo "✅ OneFlix is successfully running!"
echo "👉 Access Seerr Request Dashboard at: http://localhost:5055"
echo "👉 Access Jellyfin Server at:          http://localhost:8097"
echo ""
echo "⚠️ IMPORTANT: When configuring services in the UI, use the internal hostnames (e.g., flix_theater) and internal ports. See the README for details."