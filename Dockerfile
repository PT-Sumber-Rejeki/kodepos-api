FROM golang:1.22-alpine AS builder
WORKDIR /app
COPY go.mod ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -o /bin/server ./cmd/server

FROM alpine:3.19
RUN adduser -D -u 1001 appuser
COPY --from=builder /bin/server /bin/server
USER appuser
EXPOSE 8080
CMD ["/bin/server"]
