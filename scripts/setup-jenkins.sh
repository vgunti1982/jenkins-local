#!/bin/bash

set -e

echo ""
echo "==== Jenkins Local Setup ===="
echo ""

echo "[1/3] Creating directories..."
mkdir -p jenkins-data/jenkins_home/jobs
mkdir -p jenkins-data/jenkins_home/plugins
mkdir -p jenkins-data/jenkins_home/secrets
mkdir -p jenkins-data/jenkins_home/logs
mkdir -p gcp-keys
mkdir -p ssh-keys
mkdir -p logs

chmod -R 755 jenkins-data/jenkins_home
chmod 700 ssh-keys

echo "[OK] Directories created"
echo ""

echo "[2/3] Checking SSH keys..."
if [ ! -f ssh-keys/id_rsa ]; then
    echo "[INFO] Generating SSH keys..."
    ssh-keygen -t rsa -b 4096 -f ssh-keys/id_rsa -N ""
    chmod 600 ssh-keys/id_rsa
    echo "[OK] SSH keys generated"
else
    echo "[OK] SSH keys found"
fi

echo ""

echo "[3/3] Checking GCP service account..."
if [ ! -f gcp-keys/service-account.json ]; then
    echo "[WARNING] GCP service account not found"
    echo "Please add: cp /path/to/service-account.json gcp-keys/"
else
    echo "[OK] GCP service account found"
fi

echo ""
echo "[OK] Setup complete!"
echo ""
