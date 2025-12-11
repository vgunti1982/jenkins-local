#!/bin/bash

set -e

echo ""
echo "==== Starting Jenkins ===="
echo ""

if ! command -v docker > /dev/null 2>&1; then
    echo "[ERROR] Docker is not installed"
    exit 1
fi

if ! command -v docker-compose > /dev/null 2>&1; then
    echo "[ERROR] Docker Compose is not installed"
    exit 1
fi

echo "[1/3] Building Docker image..."
docker-compose build

echo ""
echo "[2/3] Starting services..."
docker-compose up -d

echo ""
sleep 5

echo "[3/3] Waiting for Jenkins to be ready..."
for i in $(seq 1 120); do
    if docker-compose exec jenkins curl -s http://localhost:8080 > /dev/null 2>&1; then
        echo "[OK] Jenkins is ready!"
        break
    fi
    echo -n "."
    sleep 1
done

echo ""
echo "==== Jenkins Started Successfully ===="
echo ""
echo "Access Jenkins: http://localhost:8080"
echo "Get admin password: docker-compose logs jenkins | grep initialAdminPassword"
echo ""
