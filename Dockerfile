# syntax=docker/dockerfile:1

##
## Build
##
FROM golang:1.27-alpine AS build

WORKDIR /app

COPY go.mod ./
COPY go.sum ./
RUN go mod download

COPY *.go ./

RUN apk add build-base
RUN go build -o /reddit-notifier

##
## Deploy
##
FROM alpine:3.25

COPY --from=build /reddit-notifier /reddit-notifier

CMD ["/reddit-notifier"]
