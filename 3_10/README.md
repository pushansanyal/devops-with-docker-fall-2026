The original health service used the full Python image and ran as root.
The updated image uses Python slim and a numeric non-root user.
Build each file with `docker build -f Dockerfile.before -t dwd-before .` and
`docker build -f Dockerfile.after -t dwd-after .`. Compare with `docker image ls`.
