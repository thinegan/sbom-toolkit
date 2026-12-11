FROM alpine:3.22

ARG SYFT_VERSION
ARG GRYPE_VERSION

RUN apk add --no-cache \
    bash \
    curl \
    jq \
    ca-certificates \
    coreutils

RUN test -n "$SYFT_VERSION" && \
    curl -sSfL https://raw.githubusercontent.com/anchore/syft/main/install.sh \
    | sh -s -- -b /usr/local/bin "$SYFT_VERSION"

RUN test -n "$GRYPE_VERSION" && \
    curl -sSfL https://raw.githubusercontent.com/anchore/grype/main/install.sh \
    | sh -s -- -b /usr/local/bin "$GRYPE_VERSION"

RUN syft version && grype version

WORKDIR /workspace

ENTRYPOINT ["/bin/bash"]
