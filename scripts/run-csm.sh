echo "Shutting down CSM service"
docker compose -f csm-docker-compose.yml down
echo "Loading CSM images"
docker load -i csm-backend-prod.tar
docker load -i csm-mqtt-prod.tar
docker load -i csm-nginx-prod.tar
docker load -i csm-websockets-prod.tar
docker image prune -f
echo "removing .tar files"
rm csm-backend-prod.tar csm-mqtt-prod.tar csm-nginx-prod.tar csm-websockets-prod.tar
echo "Starting CSM service"
docker compose -f csm-docker-compose.yml up -d
