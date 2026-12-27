# syntax=docker/dockerfile:1

# Build context must be this repo's *parent* directory, with a sibling
# microtak-server checkout next to this one (docker-publish.yml checks out
# the server version Cargo.lock records, like publish-binaries.yml):
#
#   docker build -f microtak-admin-web/Dockerfile .
#
# Cargo.toml's [dev-dependencies] has a path dependency on ../microtak-server
# (used by tests/e2e.rs). Even this plain release build needs that manifest
# present to resolve; it only reads the server's Cargo.toml, never its
# source, and the binary doesn't depend on the server crate at all.
FROM rust:1-slim-bookworm AS builder
WORKDIR /build

COPY microtak-server/Cargo.toml microtak-server/Cargo.lock /microtak-server/

# Cache dependency compilation separately from source changes, the same way
# microtak-server's own Dockerfile does.
COPY microtak-admin-web/Cargo.toml microtak-admin-web/Cargo.lock ./
RUN mkdir -p src \
    && echo "fn main() {}" > src/main.rs \
    && echo "" > src/lib.rs \
    && cargo build --release --locked --bin microtak-admin-web \
    && rm -rf src

# src/pages.rs embeds assets/app.css (include_str!), so it has to be there.
COPY microtak-admin-web/assets ./assets
COPY microtak-admin-web/src ./src
RUN touch src/main.rs src/lib.rs \
    && cargo build --release --locked --bin microtak-admin-web

# ---- Runtime stage --------------------------------------------------------
FROM debian:bookworm-slim AS runtime

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    tini \
    && rm -rf /var/lib/apt/lists/*

RUN useradd --system --create-home --home-dir /home/microtak-admin-web --uid 10001 --shell /usr/sbin/nologin microtak-admin-web

COPY --from=builder /build/target/release/microtak-admin-web /usr/local/bin/microtak-admin-web

# Inside a container the default 127.0.0.1 would be unreachable from outside
# it. Everything else is required configuration (README.md "Configuration").
ENV MICROTAK_ADMIN_WEB_BIND=0.0.0.0:8090
EXPOSE 8090
USER microtak-admin-web
ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/microtak-admin-web"]
