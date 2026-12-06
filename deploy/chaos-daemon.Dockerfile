FROM scratch AS toda-amd64
ADD --checksum=sha256:fe98e8b537cce25175d4b2ec3c2c4029e864730f58271aa6fcda1072d892f942 https://github.com/chaos-mesh/toda/releases/download/v0.4.0/toda-linux-amd64.tar.gz /toda.tar.gz

FROM scratch AS toda-arm64
ADD --checksum=sha256:f4058d26f5e34a84c24e821bed17d77768b784e490dd8b2b9c7507ffec4b1806 https://github.com/chaos-mesh/toda/releases/download/v0.4.0/toda-linux-arm64.tar.gz /toda.tar.gz

FROM toda-${TARGETARCH} AS toda

FROM ghcr.io/chaos-mesh/chaos-daemon:v2.8.9
RUN --mount=type=bind,from=toda,source=/toda.tar.gz,target=/tmp/toda.tar.gz \
    tar -xzf /tmp/toda.tar.gz -C /usr/local/bin toda
