FROM ubuntu:22.04
RUN apt-get update && apt-get install -y --no-install-recommends curl && rm -rf /var/lib/apt/lists/*
COPY script.sh /script.sh
CMD ["sh", "/script.sh"]
