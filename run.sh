#!/bin/bash

IMAGE_NAME="flask-exo"
CONTAINER_NAME="flask-test"

echo "=== Arrêt du conteneur s'il existe ==="
docker stop $CONTAINER_NAME >/dev/null 2>&1

echo "=== Suppression du conteneur s'il existe ==="
docker rm $CONTAINER_NAME >/dev/null 2>&1

echo "=== Build de l'image Docker ==="
docker build -t $IMAGE_NAME .

if [ $? -ne 0 ]; then
    echo "❌ Erreur lors du build. Script arrêté."
    exit 1
fi

echo "=== Lancement du conteneur ==="
docker run -d -p 5000:5000 --name $CONTAINER_NAME $IMAGE_NAME

echo "➡️  Application disponible sur : http://localhost:5000"
