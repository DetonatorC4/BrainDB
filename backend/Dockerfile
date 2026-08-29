FROM node:20-alpine AS base
WORKDIR /app
COPY package*.json ./

# for development env [target: dev]
FROM base AS dev
RUN npm install
COPY . .
EXPOSE 3000
CMD ["npm", "run", "dev"]

# prod modules only
FROM base AS deps
RUN npm ci --omit=dev

# runtime: prod image
FROM node:20-alpine AS runtime
WORKDIR /app
ENV NODE_ENV=production
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
COPY --from=deps /app/node_modules ./node_modules
COPY --chown=appuser:appgroup . .
USER 1001
EXPOSE 3000
HEALTHCHECK --interval=30s --timeout=3s --start-period=10s \
    CMD wget -qO- http://localhost:3000/health || exit 1
CMD ["npm", "start"]