FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    git curl ca-certificates unzip xz-utils \
    && rm -rf /var/lib/apt/lists/*

# Official Flutter SDK, pinned via build arg. Brings the only Dart in the image.
ARG FLUTTER_VERSION=3.41.4
RUN git clone --depth 1 --branch ${FLUTTER_VERSION} \
    https://github.com/flutter/flutter.git /opt/flutter

# Flutter's bundled Dart on PATH. Its `dart` sits inside the SDK, so
# `dart pub get` auto-locates FLUTTER_ROOT and `dart doc` can resolve dart:ui.
ENV PATH="/opt/flutter/bin:/root/.pub-cache/bin:${PATH}"

# Trust the SDK checkout (we run as root) and fetch engine artifacts.
RUN git config --global --add safe.directory /opt/flutter \
    && flutter --version \
    && flutter precache

# Sanity check that both toolchains are on PATH.
RUN dart --version && flutter --version
