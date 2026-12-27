The workflow in .github/workflows/express-image.yml builds express-app on pushes
to main and publishes it to Docker Hub. Configure the repository secrets
DOCKERHUB_USERNAME and DOCKERHUB_TOKEN, then run
`DOCKERHUB_USERNAME=<username> docker compose up -d` in this directory.
Watchtower monitors the labeled application every 60 seconds. Its Docker socket
mount gives it control of the local Docker daemon, so run it only on a trusted host.
