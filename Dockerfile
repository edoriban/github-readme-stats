# Self-hosted github-readme-stats for Dokploy.
# express is a devDependency upstream, so dev dependencies are installed;
# --ignore-scripts skips the husky "prepare" hook, which needs a git checkout.
FROM node:22-alpine

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --ignore-scripts && npm cache clean --force

COPY . .

ENV NODE_ENV=production \
    PORT=9000

EXPOSE 9000
USER node

CMD ["node", "express.js"]
