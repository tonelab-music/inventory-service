FROM golang:1.22-alpine AS build
WORKDIR /app
FROM alpine:3.19
CMD ["/server"]
