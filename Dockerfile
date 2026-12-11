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
    VERSION="v${SYFT_VERSION#v}" && \
    curl -sSfL https://raw.githubusercontent.com/anchore/syft/main/install.sh \
    | sh -s -- -b /usr/local/bin "$VERSION"

RUN test -n "$GRYPE_VERSION" && \
    VERSION="v${GRYPE_VERSION#v}" && \
    curl -sSfL https://raw.githubusercontent.com/anchore/grype/main/install.sh \
    | sh -s -- -b /usr/local/bin "$VERSION"

RUN syft version && grype version

WORKDIR /workspace

ENTRYPOINT ["/bin/bash"]
