# Adapted from the MIT-licensed 11notes/docker-go arch.dockerfile.
# The Alpine Go compiler is the official upstream image; no 11notes utility.
FROM golang:1.27.5-alpine@sha256:8a75a689dd0c842764e6df05ff6d8a06fd2c2824f3668352f747bef28e6b39fa
ARG TARGETARCH
USER root
COPY apk-lock/ /locks/
RUN set -eux; \
    case "$TARGETARCH" in amd64) arch=x86_64 ;; arm64) arch=aarch64 ;; *) exit 1 ;; esac; \
    mkdir /packages; cd /packages; \
    while read -r digest filename; do \
      wget -q -O "$filename" "https://cdn.alpinelinux.org/v3.25/main/$arch/$filename"; \
    done < "/locks/$TARGETARCH.sha256"; \
    sha256sum -c "/locks/$TARGETARCH.sha256"; \
    apk add --no-network /packages/*.apk; \
    cd /; rm -rf /packages /locks; \
    addgroup -g 1000 docker; adduser -D -H -s /sbin/nologin -u 1000 -G docker docker; \
    mkdir -p /go/pkg/mod /go/bin /home/docker/.cache/go-build; \
    chown -R 1000:1000 /go /home/docker; \
    chmod 0755 /go /home/docker
ENV CGO_ENABLED=0 GOTOOLCHAIN=local HOME=/home/docker GOCACHE=/home/docker/.cache/go-build
LABEL org.opencontainers.image.title="HHF Go" \
      org.opencontainers.image.description="Rootless static Go toolchain with pinned Git dependency" \
      org.opencontainers.image.vendor="HHF Technology"
WORKDIR /go
USER 1000:1000
