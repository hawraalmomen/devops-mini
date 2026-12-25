# --- Stage 1: byg appen ---
FROM golang:1.27 AS build
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 go build -o server .

# --- Stage 2: kør appen ---
FROM alpine:3.22
WORKDIR /app
COPY --from=build /app/server .
ENV GIN_MODE=release
EXPOSE 8080
CMD ["./server"]