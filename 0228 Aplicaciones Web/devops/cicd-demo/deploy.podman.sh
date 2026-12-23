#!/bin/bash

set -e

echo "===== CI: CONTINUOUS INTEGRATION ====="

echo "1. Checking project..."
test -f index.html
test -f Dockerfile
echo "Project files OK"

echo "2. Running tests..."
grep -q "My first CI/CD deployment" index.html
echo "Tests passed!"

echo "3. Building podman image..."
podman build -t my-website:v2 .

echo "===== CD: CONTINUOUS DEPLOYMENT ====="

echo "4. Replacing the running application..."
podman rm -f my-website 2>/dev/null || true

podman run -d \
  --name my-website \
  -p 8080:80 \
  my-website:v2

echo "Deployment completed!"
echo "Visit http://localhost:8080"