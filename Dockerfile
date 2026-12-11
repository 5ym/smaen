FROM oven/bun:1.4 AS build
WORKDIR /app
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile
COPY . .
RUN bun run build

FROM oven/bun:1.4
WORKDIR /app
COPY --from=build /app/build build
COPY --from=build /app/node_modules node_modules
COPY package.json .
ENV NODE_ENV=production
# root にしない。SQLite (data/) だけ bun が書ける
RUN mkdir data && chown bun:bun data
USER bun
EXPOSE 3000
CMD ["bun", "./build"]
