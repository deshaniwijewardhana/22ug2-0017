# Docker Web App (22ug2-0017)

## Requirements
- Docker installed

## How to Run
1. `./prepare-app.sh` - Builds images & sets up network/volume
2. `./start-app.sh` - Starts the app (access at `http://localhost:5000`)
3. `./stop-app.sh` - Stops containers (keeps data)
4. `./remove-app.sh` - Deletes everything

## Using Docker Compose
- `docker-compose up -d` (start)
- `docker-compose down` (stop)# 22ug2-0017
