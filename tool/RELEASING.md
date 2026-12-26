# Releasing

1. Set the version in `pubspec.yaml`, write `CHANGELOG.md`, and run `dart tool/notices.dart`, which collects the licences of everything in the engine. Commit and push.
2. Run the **Release** workflow on `main` with `release` ticked: `gh workflow run Release -f release=true`. Without it, the workflow only tries the builds.

   It builds the engine for every system, then tags a commit that is not on `main`. Only that commit has the checksums of its libraries in `hook/release.dart`, and the browser's engine in `web/`. On `main` both stay empty, so its engine is always built from the source beside it.
3. Try the files of the draft release, then publish it: `gh release edit v0.1.0 --draft=false`. The **Installed** workflow then uses the release on every desktop system, without Rust.
4. For pub.dev: check out the tag, remove `publish_to: none`, and run `dart pub publish`.

Never replace a file of a published release: apps check its SHA-256 and stop building when it differs.

Whoever has no matching library, offline or on another system, builds it with Rust instead.
