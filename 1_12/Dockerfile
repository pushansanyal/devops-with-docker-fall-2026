FROM ubuntu:24.04 AS base
FROM node:16-bullseye AS node-runtime
FROM base
COPY --from=node-runtime /usr/local/ /usr/local/
WORKDIR /app
COPY . .
ARG REACT_APP_BACKEND_URL=http://localhost:8080
ENV REACT_APP_BACKEND_URL=$REACT_APP_BACKEND_URL
RUN npm ci
RUN npm run build && npm install -g serve@14
EXPOSE 5000
CMD ["serve","-s","build","-l","5000"]
