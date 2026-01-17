# ------------------------------
# Base stage
# ------------------------------
FROM node:18-alpine AS base
WORKDIR /app
COPY package*.json ./
RUN npm ci

# ------------------------------
# Development stage (UAT)
# ------------------------------
FROM base AS dev
RUN npm install --include=dev
COPY . .
EXPOSE 3000
CMD ["npm", "run", "dev"]

# ------------------------------
# Build stage
# ------------------------------
FROM base AS builder
COPY . .
RUN npm run build

# ------------------------------
# Production stage
# ------------------------------
FROM node:18-alpine AS production
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production
COPY --from=builder /app/dist ./dist
EXPOSE 3000
CMD ["npm", "start"]
