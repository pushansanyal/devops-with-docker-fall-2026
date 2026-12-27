The Express application is deployed at https://dwd-express-pushan.onrender.com.

Render's GitHub integration automatically builds the Dockerfile in
`express-app` on every push to main. The service uses the free web plan
and listens on Render's PORT. The root directory is the repository root,
so commits outside the application also trigger deployment.

The GitHub Actions workflow in `.github/workflows/render-deploy.yml` checks
the live `/health` endpoint after each push. It waits for the deployed
RENDER_GIT_COMMIT to match the GitHub commit SHA and fails if the new
version does not become available. No deploy hook is required for this
Git-backed integration.
