FROM --platform=linux/arm64 alpine:3.18 AS builder

RUN apk add --no-cache build-base
WORKDIR /app
COPY server.c ./
RUN gcc -Wall -O2 -static -o server server.c

FROM --platform=linux/arm64 alpine:3.18
RUN apk add --no-cache ca-certificates
WORKDIR /app
COPY --from=builder /app/server .
EXPOSE 8088
CMD ["./server"]