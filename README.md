# material-applications #

This repository contains example applications for the course DevOps with Docker.
## Cloud deployment

The containerized Express application is available at
https://dwd-express-pushan.onrender.com.

Render builds and deploys the Dockerfile from `express-app` on pushes to
main. The deployment workflow verifies the live revision through `/health`.
