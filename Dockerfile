
# syntax=docker/dockerfile:1

# AMD64 - Ubuntu 20.04 from Artifactory Docker Remote
FROM --platform=linux/amd64 \
    hts2-rg-multi-docker.jfrog.io/ubuntu:20.04 AS base-amd64

# ARM64 - Debian 11 from Artifactory Docker Remote
FROM --platform=linux/arm64 \
    hts2-rg-multi-docker.jfrog.io/debian:11 AS base-arm64

# Select architecture-specific base stage
ARG TARGETARCH
FROM base-${TARGETARCH} AS runtime

ARG TARGETARCH

LABEL purpose="JFrog Xray Multi-Architecture Demo"
LABEL architecture="${TARGETARCH}"

WORKDIR /demo

COPY app.sh /demo/app.sh

RUN chmod +x /demo/app.sh

RUN echo "JFrog Xray Multi-Architecture Demo" > /demo.txt && \
    echo "Architecture: ${TARGETARCH}" >> /demo.txt

CMD ["/demo/app.sh"]
