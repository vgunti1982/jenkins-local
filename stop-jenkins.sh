#!/bin/bash

set -e

echo ""
echo "==== Stopping Jenkins ===="
echo ""

echo "Stopping services..."
docker-compose stop

echo ""
echo "[OK] Jenkins stopped"
echo ""
