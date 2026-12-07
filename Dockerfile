
# BASE_IMAGE is supplied separately for each architecture
ARG BASE_IMAGE
FROM ${BASE_IMAGE}

ARG TARGETARCH
ARG TARGETOS

LABEL purpose="JFrog Xray multi-architecture vulnerability demonstration"
LABEL demo.architecture="${TARGETARCH}"
LABEL demo.os="${TARGETOS}"

# Create a separate application layer identifying the architecture.
# Vulnerable OS packages originate from the selected base image.
RUN echo "JFrog Xray Multi-Architecture Demo" > /demo.txt && \
    echo "Operating System: ${TARGETOS}" >> /demo.txt && \
    echo "Architecture: ${TARGETARCH}" >> /demo.txt

WORKDIR /demo

COPY app.sh /demo/app.sh

RUN chmod +x /demo/app.sh

CMD ["/demo/app.sh"]
