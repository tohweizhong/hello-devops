# syntax=docker/dockerfile:1

# --- Stage 1: Build a static Go binary ---
FROM golang:1.27-alpine AS builder

WORKDIR /src

# Copy module files first so dependency downloads stay cached when only code changes.
COPY go.mod go.sum* ./
RUN go mod download

COPY . .

# Stamp the deployed Git SHA / version into the binary at build time.
ARG VERSION=dev

RUN CGO_ENABLED=0 GOOS=linux go build \
    -trimpath \
    -ldflags="-s -w -X main.version=${VERSION}" \
    -o /out/server .

# --- Stage 2: Minimal, shell-less, non-root runtime ---
FROM gcr.io/distroless/static-debian12:nonroot

COPY --from=builder /out/server /server

# Documentary default; Railway injects PORT dynamically at runtime.
EXPOSE 8080

ENTRYPOINT ["/server"]
