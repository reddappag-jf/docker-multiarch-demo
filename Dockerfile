
# syntax=docker/dockerfile:1

# Select a base image according to the target architecture.
ARG TARGETARCH

FROM --platform=linux/amd64 ubuntu:20.04 AS base-amd64

FROM --platform=linux/arm64 debian:11 AS base-arm64

# Select the appropriate stage for each target platform.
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
