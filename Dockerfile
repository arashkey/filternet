# Override REGISTRY with a mirror (e.g. docker.arvancloud.ir) where Docker Hub returns 403.
ARG REGISTRY=docker.io

# Build the zero-dependency Go probe as a static binary.
FROM ${REGISTRY}/golang:1.24-alpine AS build
WORKDIR /src
COPY go.mod ./
COPY cmd ./cmd
COPY pkg ./pkg
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /filternet-go ./cmd/filternet-go

# Alpine keeps /tmp (region cache) and CA certs for TLS probes.
FROM ${REGISTRY}/alpine:3.20
RUN apk add --no-cache ca-certificates && adduser -D -u 10001 filternet \
    && mkdir /out && chown filternet /out
COPY --from=build /filternet-go /usr/local/bin/filternet-go
USER filternet
WORKDIR /out
ENTRYPOINT ["filternet-go"]
CMD ["-region", "ir", "-o", "/out/filternet-report.html"]
