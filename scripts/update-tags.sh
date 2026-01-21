#!/bin/bash

cd /home/nutanix/testapp
NEW_TAG=$(git rev-parse --short HEAD)
APP_DEPLOYMENT="/home/nutanix/testapp-cd/k8s-yamls/app-deployment.yaml"
MONGODB_DEPLOYMENT="/home/nutanix/testapp-cd/k8s-yamls/mongodb-deployment.yaml"

cd /home/nutanix/testapp-cd

# Update app-deployment.yaml
echo "Updating image tag in $APP_DEPLOYMENT to $NEW_TAG..."
sed -i "s|\(image: pkhamdee/testapp\):.*|\1:$NEW_TAG|" $APP_DEPLOYMENT

# Update mongodb-deployment.yaml
echo "Updating image tag in $MONGODB_DEPLOYMENT to $NEW_TAG..."
sed -i "s|\(image: pkhamdee/testapp-db\):.*|\1:$NEW_TAG|" $MONGODB_DEPLOYMENT

git add .
git commit -m "images updated by the CI process"
git push -o ci.skip

echo "Image tags updated to $NEW_TAG in both deployment files."