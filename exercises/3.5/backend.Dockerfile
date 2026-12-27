FROM golang:1.22-alpine
RUN addgroup -S app && adduser -S app -G app
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN go build -o /app/server .
EXPOSE 8080
USER app
CMD ["/app/server"]
