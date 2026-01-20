#!/bin/bash

COMMIT_SHORT_SHA=$(git rev-parse --short HEAD)
GITLAB_REPO="gitlab.your-registry-name.com:1234/example-app:$COMMIT_SHORT_SHA"
GITLAB_REPO_DB="gitlab.your-registry-name.com:1234/example-db:$COMMIT_SHORT_SHA"

echo "Building app image..."
podman build -t "$GITLAB_REPO" -f ./application/Dockerfile ./application

echo "Building DB image..."
podman build -t "$GITLAB_REPO_DB" -f ./application/db/Dockerfile ./application/db

# echo "changing docker-compose.yaml image to $GITLAB_REPO_DB"
# sed -i "s|\(image: gitlab.octopuscs.com:4567/eitanpod/octopus-exercise/app-db\):.*|\1:$COMMIT_SHORT_SHA|" application/docker-compose.yaml