#!/bin/bash

echo ""
echo "==== Verifying Installed Tools ===="
echo ""

if ! docker-compose ps | grep -q jenkins-local; then
    echo "[ERROR] Jenkins is not running"
    echo "Start Jenkins with: ./start-jenkins.sh"
    exit 1
fi

echo "Checking tools..."
echo ""

echo -n "Terraform: "
if docker-compose exec jenkins terraform version > /dev/null 2>&1; then
    echo "[OK]"
else
    echo "[NOT FOUND]"
fi

echo -n "Ansible: "
if docker-compose exec jenkins ansible --version > /dev/null 2>&1; then
    echo "[OK]"
else
    echo "[NOT FOUND]"
fi

echo -n "Google Cloud SDK: "
if docker-compose exec jenkins gcloud --version > /dev/null 2>&1; then
    echo "[OK]"
else
    echo "[NOT FOUND]"
fi

echo -n "Git: "
if docker-compose exec jenkins git --version > /dev/null 2>&1; then
    echo "[OK]"
else
    echo "[NOT FOUND]"
fi

echo -n "Python: "
if docker-compose exec jenkins python3 --version > /dev/null 2>&1; then
    echo "[OK]"
else
    echo "[NOT FOUND]"
fi

echo ""
echo "[OK] Tool verification complete!"
echo ""
