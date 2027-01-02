# Worker image: a heph-worker base plus a C toolchain
# (build-essential) and the pinned Rattle toolchain.
# The whole base reference is supplied by the caller (no default), because
# heph's local build and the publishing workflow pass different names.
ARG HEPH_WORKER_BASE
FROM ${HEPH_WORKER_BASE}

# C toolchain (gcc, cc, libc6-dev, make) from the distribution's apt archive,
# so Bazel's Rust rules can link. One layer; the build fails if gcc or cc is
# missing. No USER is set here: the base runs as root (the ln -s into
# /usr/local/bin below needs that), so the final USER is unchanged.
RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential \
    && rm -rf /var/lib/apt/lists/* \
    && gcc --version \
    && cc --version

# Toolchain, pinned by digest. Nothing is built from source.
# Paths inside the toolchain image are assumed, not yet proved by a build.
COPY --from=ghcr.io/martinshane/rattle-toolchain@sha256:31c9d8ccd5b2340cdeeaab08a767a8aa426a063632bd0c123c2c7d358234e137 /opt/rattle /opt/rattle
COPY --from=ghcr.io/martinshane/rattle-toolchain@sha256:31c9d8ccd5b2340cdeeaab08a767a8aa426a063632bd0c123c2c7d358234e137 /usr/local/bin/bazel /usr/local/bin/bazel

# Fail the build unless the compiler is the expected binary, then put it on PATH.
RUN set -eu; \
    expected=f33002fbf311d44a0c1d4df229dbcbed5bdb06e401a992fb12f615fdc35747e0; \
    actual="$(sha256sum /opt/rattle/rattle/build/rattle | cut -d' ' -f1)"; \
    if [ "$actual" != "$expected" ]; then \
        echo "rattle compiler sha256 mismatch: expected $expected, got $actual" >&2; \
        exit 1; \
    fi; \
    ln -s /opt/rattle/rattle/build/rattle /usr/local/bin/rattle
