#!/bin/bash

# 1. Check Prerequisites
echo "Checking prerequisites..."
if ! [ -x "$(command -v docker)" ]; then
  echo "Error: docker is not installed." >&2
  exit 1
fi

if ! [ -x "$(command -v docker-compose)" ]; then
  echo "Error: docker-compose is not installed." >&2
  exit 1
fi

if [ ! -f .env ]; then
    echo "Creating .env from .env.example..."
    cp .env.example .env
fi

# 2. Clean State
echo "Cleaning up old containers..."
docker-compose down -v

# 3. Build & Launch
echo "Building and launching containers..."
docker-compose up --build -d

# 4. Health Check
echo "Waiting for application to be ready..."
MAX_RETRIES=30
COUNT=0

while [ $COUNT -lt $MAX_RETRIES ]; do
    response=$(curl -s -o /dev/null -w "%{http_code}" http://localhost/api/todos)
    if [ "$response" == "200" ]; then
        echo "[SUCCESS] Application is live at http://localhost"
        exit 0
    fi
    echo "Waiting... ($COUNT/$MAX_RETRIES)"
    sleep 5
    COUNT=$((COUNT+1))
done

echo "[ERROR] Application failed to start."
exit 1
