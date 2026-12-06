FROM scratch AS toda-amd64
ADD --checksum=sha256:34685fb5c2764be25bb6a3087f3c41ce4a8b6155de15f70837c4199daf80f64f https://github.com/chaos-mesh/toda/releases/download/v0.4.1/toda-linux-amd64.tar.gz /toda.tar.gz

FROM scratch AS toda-arm64
ADD --checksum=sha256:5c31f16af050038bf8205920fc313651605cc7de8855f7d91d31a747eb3f0fd9 https://github.com/chaos-mesh/toda/releases/download/v0.4.1/toda-linux-arm64.tar.gz /toda.tar.gz

FROM toda-${TARGETARCH} AS toda

FROM ghcr.io/chaos-mesh/chaos-daemon:v2.8.9
RUN --mount=type=bind,from=toda,source=/toda.tar.gz,target=/tmp/toda.tar.gz \
    tar -xzf /tmp/toda.tar.gz -C /usr/local/bin toda
