FROM node:22-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev && npm cache clean --force
COPY --chown=node:node index.js ./
USER node
ENV PORT=8080
EXPOSE 8080
CMD ["node", "index.js"]
