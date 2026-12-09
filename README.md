# Automated Deployment of Flask Applications

Ce dépôt contient deux applications Flask :
- `flask_app` (Port 5050) : Application principale
- `flask_app_login` (Port 5051) : Application d'authentification

## Installation manuelle (venv)
1. Créer l'environnement virtuel : `python3 -m venv .venv`
2. Activer l'environnement : `source .venv/bin/activate`
3. Installer les dépendances : `pip install -r flask_app/requirements.txt`
4. Lancer les applications : `python3 flask_app/flask_app.py` et `python3 flask_app_login/flask_app_login.py`
