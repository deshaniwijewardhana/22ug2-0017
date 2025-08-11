echo "Removing app..."
docker rm -f webapp redis
docker network rm app-network
docker volume rm redis-data
docker rmi webapp
echo "App removed successfully!"
