This is a Docker Compose manual build of Nextcloud. Docker and Docker Compose required for run

How to run:
docker compose up -d

How to shutdown:
docker compose stop

Structure:
nextcloud-docker/

  |-- Dockerfile (Docker building manifest)
  
  |-- compose.yaml (Docker Compose building manifest)
  
  |-- nextcloud.conf (Apache conf)
  
  |-- php.ini (Additional PHP settings)
  
  |-- entrypoint.sh (Environment initialization and running Apache)
  
  |-- README.md (README, kek)
