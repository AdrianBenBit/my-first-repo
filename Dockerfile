## Etapa de compilacion
FROM node:27.0.0-alpha.0.2.0-alpine3.23 AS build

WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci

COPY tsconfig.json ./
COPY src ./src
RUN npm run build

## Etapa de Construccion
FROM node:27.0.0-alpha.0.2.0-alpine3.23 AS runtime

WORKDIR /app
ENV NODE_ENV=production
COPY --from=build /app/dist ./dist

## Etapa de runtime
CMD ["node", "dist/index.js"]
