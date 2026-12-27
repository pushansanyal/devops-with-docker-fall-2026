# Docker build context exclusions

The example .dockerignore starts with the exercise repository's .gitignore
and additionally excludes Git history, GitHub workflows, documentation,
tests, README.md and .npmrc. Excluding .env files, backups, dependency
directories, logs and local editor/agent files reduces the build context
and avoids copying credentials or local data into image layers.

Review exclusions for each build. Keep package manifests, lockfiles and
application source, and explicitly include files required by the build.
