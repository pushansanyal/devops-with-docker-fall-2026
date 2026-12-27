The Express container in ../express-app is prepared for Render's free web
service using the root render.yaml blueprint. The service reads the PORT
environment variable supplied by Render. After provisioning the service, set
its deploy hook as the GitHub Actions secret RENDER_DEPLOY_HOOK. The workflow
in .github/workflows/render-deploy.yml triggers a new deployment on every
push to main. The hook is a secret and must never be committed.

Deployment and verification require an authorized Render account and a live
service. This configuration alone does not establish that deployment succeeded.
