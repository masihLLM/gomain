# Build stage
FROM golang:1.22-alpine AS builder

WORKDIR /app

COPY main.go .
COPY go.mod .

RUN go mod download
RUN CGO_ENABLED=0 GOOS=linux go build -a -installsuffix cgo -o server main.go

# Final stage
FROM alpine:latest

WORKDIR /root/

COPY --from=builder /app/server .

EXPOSE 8080

CMD ["./server"]
