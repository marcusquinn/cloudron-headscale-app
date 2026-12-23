FROM cloudron/base:6.0.2@sha256:3b2c72e405f6e04abd52d22fc285e08710df9e6bdaef3c1850b0c27f00d5bc7b

LABEL org.opencontainers.image.source="https://github.com/marcusquinn/cloudron-headscale-app"

ARG HEADSCALE_VERSION=0.29.9
ARG HEADSCALE_SHA256=b40becb5d94675a05fa7ec11a5ccd0c5c92ecaf03aee80afd3b0c05ef1cfe746

ENV PATH="/app/code/bin:${PATH}" \
    HEADSCALE_CONFIG=/app/data/config.yaml \
    HEADSCALE_VERSION=${HEADSCALE_VERSION}

RUN test -s /etc/ssl/certs/ca-certificates.crt && command -v curl && command -v gosu \
    && mkdir -p /app/code/bin \
    && curl --fail --location --retry 3 --output /app/code/bin/headscale "https://github.com/juanfont/headscale/releases/download/v${HEADSCALE_VERSION}/headscale_${HEADSCALE_VERSION}_linux_amd64" \
    && printf '%s  %s\n' "${HEADSCALE_SHA256}" /app/code/bin/headscale | sha256sum --check --strict \
    && chmod 0755 /app/code/bin/headscale

COPY config.template.yaml start.sh /app/code/
RUN chmod 0755 /app/code/start.sh
EXPOSE 8080 3480/udp
CMD ["/app/code/start.sh"]
