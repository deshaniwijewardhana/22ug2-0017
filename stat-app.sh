
echo "Starting app..."
docker run -d --name redis --network app-network -v redis-data:/data --restart unless-stopped redis:alpine
docker run -d --name webapp --network app-network -p 5000:3000 --restart unless-stopped webapp
echo "App is running at http://localhost:5000"
