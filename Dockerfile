FROM oven/bun:1.5 AS build
WORKDIR /app
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile
COPY . .
RUN bun run build
# 配信用にはシェルが無いので、SQLite を置く data/ はここで作って uid 1000 の持ち物で写す
RUN mkdir -p /rootfs/app/data && chown 1000:1000 /rootfs/app/data

# 1 つの実行ファイル (bun build --compile --trim。画面のファイルも中) と glibc だけの distroless
FROM gcr.io/distroless/base-nossl-debian13:latest@sha256:aab9cf53da97798026be648b5437aedac7ea65ef03cdc43b2a5f362e07f4f603
WORKDIR /app
COPY --from=build /rootfs/ /
COPY --from=build /app/build/server /usr/local/bin/smaen
ENV NODE_ENV=production
USER 1000:1000
EXPOSE 3000
ENTRYPOINT ["/usr/local/bin/smaen"]
