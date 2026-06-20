FROM ghcr.io/dart-musl/dart:3.10.0 AS dart-builder

WORKDIR /server

COPY . .
RUN dart pub get

RUN dart compile exe ./bin/emz.dart -o ./bin/server

FROM alpine:3.22
RUN apk add --no-cache libgcc libstdc++ openssl

COPY --from=dart-builder /server/bin/server /app/bin/

WORKDIR /app/bin

EXPOSE 8080/tcp
CMD ["/app/bin/server"]