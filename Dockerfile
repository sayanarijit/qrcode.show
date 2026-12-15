FROM rust:1-slim-bookworm AS builder
WORKDIR /app
COPY . .
RUN cargo build --release --bin axum-server

FROM debian:bookworm-slim
WORKDIR /app
COPY --from=builder /app/target/release/axum-server /usr/local/bin/app
CMD ["app"]
