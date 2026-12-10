FROM node:22-bookworm-slim AS build
WORKDIR /app
COPY shima-source.zip /tmp/shima-source.zip
RUN apt-get update && apt-get install -y --no-install-recommends unzip && unzip -q /tmp/shima-source.zip -d /app
ENV NEXT_TELEMETRY_DISABLED=1
RUN npm ci && npm run build && npm prune --omit=dev

FROM node:22-bookworm-slim
WORKDIR /app
COPY --from=build --chown=node:node /app /app
ENV NODE_ENV=production NEXT_TELEMETRY_DISABLED=1 PORT=10000
USER node
EXPOSE 10000
CMD ["npm", "start", "--", "--hostname", "0.0.0.0"]
