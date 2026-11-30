docker compose -f docker-compose-dev.yml pull \
    csm-mosquitto-dev \
    csm-frontend-dev \
    csm-postgres-db-dev \
    csm-nginx

docker compose -f docker-compose-dev.yml build \
    csm-websockets-dev \
    csm-backend-dev

make install

cp backend/.env.example backend/.env
