function prodSave() {
	docker save -o /tmp/csm-backend-prod.tar csm-backend:prod
	docker save -o /tmp/csm-mqtt-prod.tar csm-mqtt:prod
	docker save -o /tmp/csm-nginx-prod.tar csm-nginx:prod
	docker save -o /tmp/csm-websockets-prod.tar csm-websockets:prod
}

function prodPush() {
	scp /tmp/{csm-backend-prod.tar,csm-mqtt-prod.tar,csm-nginx-prod.tar,csm-websockets-prod.tar} $1
	scp docker-compose.yml $1/csm-docker-compose.yml
}
