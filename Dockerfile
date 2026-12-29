# Stage 1: Builder
FROM rust:1.101-alpine AS builder

RUN apk add --no-cache cmake make musl-dev gcc g++ pkgconfig openssl-dev

WORKDIR /app
COPY . .
RUN cargo build --release

# Stage 2: Runtime
FROM alpine:3.25
RUN apk add --no-cache ca-certificates

COPY --from=builder /app/target/release/komeo-mqtt /usr/local/bin/komeo-mqtt

ENTRYPOINT ["/usr/local/bin/komeo-mqtt"]
