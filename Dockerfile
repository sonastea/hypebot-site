FROM node:26-alpine AS build

ENV PUBLIC_HYPEAPI="https://hypebot.dev"

WORKDIR /app
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
RUN npm install -g --allow-scripts=pnpm "$(node -p 'require("./package.json").packageManager')"
RUN pnpm install --frozen-lockfile
COPY . .
RUN pnpm build

FROM httpd:2.4.72 AS runtime
COPY --from=build /app/dist /usr/local/apache2/htdocs/
EXPOSE 80
