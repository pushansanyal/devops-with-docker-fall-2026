This development status service runs in Compose with the Python source mounted
read only for quick edits and a named volume for its visit counter.
Run `docker compose up --build`, then visit http://localhost:8000.
Restart the container to see the count persist.
