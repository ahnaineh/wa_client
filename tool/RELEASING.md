# Releasing

The Dart package names the exact libraries it downloads, so they come first.

1. Set the version in `pubspec.yaml` and write `CHANGELOG.md`.
2. Tag and push: `git tag v0.1.0 && git push origin v0.1.0`. The **Release** workflow builds the engine for every system into a draft release. Run it by hand on GitHub to try the builds without a release.
3. Publish the draft, then fetch its files: `gh release download v0.1.0 --dir build/release`.
4. Pin them: `dart tool/pin_release.dart https://github.com/ahnaineh/wa_client/releases/download/v0.1.0 build/release`. This writes `hook/release.dart`.
5. Unpack the browser's part: `tar -xzf build/release/web.tar.gz`.
6. Run the tests, commit, remove `publish_to: none` if it is still there, and run `dart pub publish`.

Never replace a file of a published release: apps check its SHA-256 and stop building when it differs.

Whoever has no matching library, offline or on another system, builds it with Rust instead.
