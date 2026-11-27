FROM rust:1-bookworm AS build
WORKDIR /src
COPY . .
ARG BIN
RUN cargo build --release -p ${BIN} && cp target/release/${BIN} /app

FROM debian:bookworm-slim
COPY --from=build /app /usr/local/bin/app
ENTRYPOINT ["/usr/local/bin/app"]
