FROM ghcr.io/renovatebot/renovate:45.57.0

# Installing a CA needs root.
USER root
COPY antrema-cassl.crt /usr/local/share/ca-certificates/antrema-cassl.crt
COPY antrema-caroot.crt /usr/local/share/ca-certificates/antrema-caroot.crt
COPY antrema-caopenvpn.crt /usr/local/share/ca-certificates/antrema-caopenvpn.crt
COPY antrema-caemail.crt /usr/local/share/ca-certificates/antrema-caemail.crt
RUN update-ca-certificates
COPY --chmod=755 kps-values-merge /usr/local/bin/kps-values-merge
USER 12021

# Node.js has its own CA store: point it to the system one.
ENV NODE_EXTRA_CA_CERTS=/etc/ssl/certs/ca-certificates.crt
