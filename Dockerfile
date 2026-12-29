FROM node:26-alpine AS build

ENV PUBLIC_HYPEAPI="https://hypebot.dev"

WORKDIR /app
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./
RUN npm install -g --allow-scripts=pnpm "$(node -p 'require("./package.json").packageManager')"
RUN pnpm install --prod --frozen-lockfile
COPY . .
RUN pnpm build

FROM nginx:1.31.11-alpine AS runtime
RUN rm -rf /usr/share/nginx/html
COPY nginx.conf /etc/nginx/nginx.conf
COPY --from=build /app/dist /usr/share/nginx/html/
USER nginx
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
