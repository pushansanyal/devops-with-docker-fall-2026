# Express image deployment pipeline

The GitHub Actions workflow in .github/workflows/express-image.yml builds
express-app and pushes pushansanyal/dwd-express:latest to Docker Hub when
the application changes on main. It authenticates with the repository
secrets DOCKERHUB_USERNAME and DOCKERHUB_TOKEN.

Docker Hub: https://hub.docker.com/r/pushansanyal/dwd-express

Run the published image and Watchtower from this directory.

```sh
DOCKERHUB_USERNAME=pushansanyal docker compose up -d
```

On PowerShell, set $env:DOCKERHUB_USERNAME to pushansanyal before running
docker compose up -d. Open http://127.0.0.1:3000.

Watchtower polls every 60 seconds and only updates containers in the
dwd-course-3-1 scope. Its Docker socket mount grants control of the local
Docker daemon, so use it on a trusted host.

## Verification

GitHub Actions published release 1 in run
https://github.com/pushansanyal/devops-with-docker-fall-2026/actions/runs/52084972778.
After the release 2 code change, Watchtower reported one updated container
and the running HTTP endpoint returned the release 2 message.
