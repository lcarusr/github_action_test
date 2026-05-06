FROM golang:1.25 as builder

WORKDIR /app
COPY . .

RUN go mod tidy
RUN go build -o app

FROM debian:stable-slim

WORKDIR /app
COPY --from=builder /app/app .

CMD ["./app"]
