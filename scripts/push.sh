#!/bin/bash

COMMIT_SHORT_SHA=$(/home/nutanix/testapp/git rev-parse --short HEAD)
GITLAB_REPO="10.38.252.79/demo/testapp:$COMMIT_SHORT_SHA"
GITLAB_REPO_DB="10.38.252.79/demo/testapp-db:$COMMIT_SHORT_SHA"

echo "Pushing app image to the registry."
docker push "$GITLAB_REPO"

echo "Pushing DB image to the registry."
docker push "$GITLAB_REPO_DB"

docker rmi $GITLAB_REPO $GITLAB_REPO_DB