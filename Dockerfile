FROM golang:1.24-alpine AS build

RUN apk add --no-cache git
RUN git clone https://github.com/tailscale/ts-plug.git /src
WORKDIR /src
RUN GOTOOLCHAIN=auto CGO_ENABLED=0 GOOS=linux go build -o /ts-unplug ./cmd/ts-unplug

FROM gcr.io/distroless/static-debian12
COPY --from=build /ts-unplug /ts-unplug
ENTRYPOINT ["/ts-unplug"]
