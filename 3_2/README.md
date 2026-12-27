The Express application is deployed at https://dwd-express-pushan.onrender.com.

On every push to main, GitHub Actions calls the Render deploy hook with the
pushed commit SHA. The service builds the Dockerfile in `express-app` using
the free web plan and listens on Render's PORT. Render's separate automatic
deployment setting is off to avoid duplicate deployments.

The workflow then checks the live `/health` endpoint until its
RENDER_GIT_COMMIT matches the pushed SHA. The hook is stored as the GitHub
Actions secret RENDER_DEPLOY_HOOK and is never committed.
