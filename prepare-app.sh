#!/bin/bash
echo "Preparing app..."
docker build -t webapp ./webapp
docker network create app-network
docker volume create redis-data
echo "App resources prepared!"
