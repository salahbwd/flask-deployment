#!/bin/bash
set -e

echo "=== 1. Mise à jour et installation des paquets système ==="
sudo apt-get update -y
sudo apt-get install -y python3 python3-pip python3-venv git

echo "=== 2. Création des dossiers de travail ==="
mkdir -p ~/apps
cd ~/apps

echo "=== 3. Création de l'environnement virtuel Python (venv) ==="
python3 -m venv .venv
source .venv/bin/activate

echo "=== 4. Mise à jour de pip et installation des dépendances ==="
pip install --upgrade pip
if [ -f "flask_app/requirements.txt" ]; then
    pip install -r flask_app/requirements.txt
fi
if [ -f "flask_app_login/requirements.txt" ]; then
    pip install -r flask_app_login/requirements.txt
fi

echo "=== Préparation terminée avec succès ! ==="
