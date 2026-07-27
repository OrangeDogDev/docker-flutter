# docker-flutter

Minimal Debian-based Docker image bundling the [Flutter](https://flutter.dev) SDK,
published to [`ghcr.io/orangedogdev/flutter`](https://github.com/orgs/OrangeDogDev/packages/container/package/flutter).

The image is built from the official `debian:bookworm-slim` base with the Flutter
SDK cloned from the official [`flutter/flutter`](https://github.com/flutter/flutter)
repository — no third-party base images. Flutter's bundled Dart is the only Dart
in the image and is first on `PATH`, so plain `dart` and `flutter` both work,
and `dart pub get` / `dart doc` resolve `sdk: flutter` dependencies and `dart:ui`.

## Usage

```dockerfile
FROM ghcr.io/orangedogdev/flutter:3.41.4

# your build steps, e.g.
RUN dart pub global activate my_tool
```

Or run directly:

```sh
docker run --rm ghcr.io/orangedogdev/flutter:latest flutter --version
```

## Tags

Each published version is tagged with its Flutter SDK version (e.g. `3.35.1`) plus
`latest`.

## Publishing

Images are built and pushed by the [`publish`](.github/workflows/publish.yml)
GitHub Actions workflow. Trigger it manually (**Actions → Publish Flutter image →
Run workflow**) and enter the desired Flutter SDK version (a git tag from the
`flutter/flutter` repo). The workflow tags the result as both that version and
`latest`.

The published package is **public** — no authentication is needed to pull it.
