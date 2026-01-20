#!/bin/bash

COMMIT_SHORT_SHA=$(git rev-parse --short HEAD)
GITLAB_REPO="10.38.252.79/demo/testapp:$COMMIT_SHORT_SHA"
GITLAB_REPO_DB="10.38.252.79/demo/testapp-db:$COMMIT_SHORT_SHA"


git pull https://gitlab.ntnxlab.local/demo/testapp.git
cd testapp

echo "Building app image..."
docker build -t "$GITLAB_REPO" -f ./Dockerfile ./

echo "Building DB image..."
docker build -t "$GITLAB_REPO_DB" -f ./db/Dockerfile ./db

# echo "changing docker-compose.yaml image to $GITLAB_REPO_DB"
#sed -i "s|\(image: 10.38.252.79/demo/testapp-db\):.*|\1:$COMMIT_SHORT_SHA|" application/docker-compose.yaml