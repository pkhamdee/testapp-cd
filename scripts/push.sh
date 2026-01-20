#!/bin/bash

COMMIT_SHORT_SHA=$(git rev-parse --short HEAD)
GITLAB_REPO="gitlab.your-registry-name.com:1234/example-app:$COMMIT_SHORT_SHA"
GITLAB_REPO_DB="gitlab.your-registry-name.com:1234/example-db:$COMMIT_SHORT_SHA"

echo "Pushing app image to the registry."
docker push "$GITLAB_REPO"

echo "Pushing DB image to the registry."
docker push "$GITLAB_REPO_DB"

docker rmi $GITLAB_REPO $GITLAB_REPO_DB