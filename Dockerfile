FROM node:20-bookworm-slim

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

RUN npx playwright install --with-deps

COPY playwright.config.ts ./
COPY tests/ ./tests/

CMD ["npx", "playwright", "test", "--reporter=html,line"]
