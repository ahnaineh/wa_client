import 'dart:io';

import 'package:code_assets/code_assets.dart';
import 'package:hooks/hooks.dart';

import 'download.dart';

/// Supplies a local, downloaded or freshly built native library.
///
/// In the app's pubspec.yaml:
///
/// ```yaml
/// hooks:
///   user_defines:
///     wa_client:
///       library: path/to/library.so     # use this file
///       download: false               # skip release binaries
///       cargo_target_dir: /path/to/dir  # where Rust keeps its build files
/// ```
Future<void> main(List<String> args) => build(args, (input, output) async {
  if (!input.config.buildCodeAssets) return;
  final code = input.config.code;
  final target = _rustTarget(code);
  final name = code.targetOS.dylibFileName('wa_client_core');
  final given = input.userDefines.path('library');
  final prebuilt = input.packageRoot.resolve('prebuilt/$target/$name');

  final Uri library;
  if (given != null) {
    library = given;
    output.dependencies.add(library);
  } else if (File.fromUri(prebuilt).existsSync()) {
    library = prebuilt;
    output.dependencies.add(library);
  } else {
    final downloaded = await downloadLibrary(shared: input.outputDirectoryShared, asset: '$target-$name', enabled: input.userDefines['download'] != false);
    library = downloaded ?? await _compile(input, output, target, name);
  }
  // Under its own name, because an app bundle needs it.
  final file = input.outputDirectory.resolve(name);
  await File.fromUri(library).copy(file.toFilePath());
  output.assets.code.add(CodeAsset(package: input.packageName, name: 'src/native.dart', linkMode: DynamicLoadingBundled(), file: file));
});

String _rustTarget(CodeConfig code) {
  final cpu = switch (code.targetArchitecture) {
    Architecture.arm64 => 'aarch64',
    Architecture.arm => 'armv7',
    Architecture.x64 => 'x86_64',
    Architecture.ia32 => 'i686',
    final other => throw UnsupportedError('wa_client does not run on $other'),
  };
  return switch (code.targetOS) {
    OS.linux => '$cpu-unknown-linux-gnu',
    OS.windows => '$cpu-pc-windows-msvc',
    OS.macOS => '$cpu-apple-darwin',
    OS.android when cpu == 'armv7' => 'armv7-linux-androideabi',
    OS.android => '$cpu-linux-android',
    OS.iOS when code.iOS.targetSdk == IOSSdk.iPhoneSimulator && cpu == 'aarch64' => 'aarch64-apple-ios-sim',
    OS.iOS => '$cpu-apple-ios',
    final other => throw UnsupportedError('wa_client does not run on $other'),
  };
}

Future<Uri> _compile(BuildInput input, BuildOutputBuilder output, String target, String name) async {
  final rust = input.packageRoot.resolve('rust/');
  final targetDir = input.userDefines.path('cargo_target_dir') ?? input.outputDirectoryShared.resolve('cargo/');
  final environment = {'CARGO_TARGET_DIR': targetDir.toFilePath(), ...await _compilers(input.config.code, target, rust)};

  // Without rustup, the installed Rust may still know this target.
  await _run('rustup', ['target', 'add', target], rust, environment, optional: true);
  await _run('cargo', ['build', '--release', '--locked', '--target', target], rust, environment);

  output.dependencies.addAll([
    for (final folder in ['src/', 'vendor/'])
      for (final entry in Directory.fromUri(rust.resolve(folder)).listSync(recursive: true))
        if (entry is File) entry.uri,
    for (final file in ['Cargo.toml', 'Cargo.lock', 'build.rs', 'rust-toolchain.toml']) rust.resolve(file),
  ]);
  return Directory.fromUri(targetDir).uri.resolve('$target/release/$name');
}

/// What the compilers need to know, where Rust cannot find it out.
Future<Map<String, String>> _compilers(CodeConfig code, String target, Uri folder) async => switch (code.targetOS) {
  OS.android => _androidCompilers(code, target),
  OS.iOS => {'IPHONEOS_DEPLOYMENT_TARGET': _version(code.iOS.deploymentVersion)},
  OS.macOS => {
    'MACOSX_DEPLOYMENT_TARGET': _version(code.macOS.deploymentVersion),
    // Xcode puts a compiler first in the PATH that does not know where the headers are.
    if (await _run('xcrun', ['--sdk', 'macosx', '--show-sdk-path'], folder, const {}, optional: true) case final sdk?) 'SDKROOT': sdk.trim(),
  },
  _ => const {},
};

String _version(AppleVersion version) => '${version.major}.${version.minor}';

/// Android has a kit with its own compilers.
Map<String, String> _androidCompilers(CodeConfig code, String target) {
  final compiler = code.cCompiler;
  if (compiler == null) throw StateError('wa_client needs the Android NDK to be installed');
  final variable = target.replaceAll('-', '_');
  final prefix = target == 'armv7-linux-androideabi' ? 'armv7a-linux-androideabi' : target;
  final bin = compiler.compiler.resolve('.');
  final suffix = Platform.isWindows ? '.cmd' : '';
  final clang = bin.resolve('$prefix${code.android.targetNdkApi}-clang$suffix').toFilePath();
  return {
    'CC_$variable': clang,
    'AR_$variable': compiler.archiver.toFilePath(),
    'CARGO_TARGET_${variable.toUpperCase()}_LINKER': clang,
  };
}

Future<String?> _run(String tool, List<String> arguments, Uri folder, Map<String, String> environment, {bool optional = false}) async {
  final home = Platform.environment['HOME'] ?? Platform.environment['USERPROFILE'];
  final cargoHome = Platform.environment['CARGO_HOME'] ?? '$home/.cargo';
  final installed = File('$cargoHome/bin/$tool${Platform.isWindows ? '.exe' : ''}');
  final ProcessResult result;
  try {
    result = await Process.run(installed.existsSync() ? installed.path : tool, arguments, workingDirectory: folder.toFilePath(), environment: environment);
  } on ProcessException {
    if (optional) return null;
    throw StateError('wa_client is built with Rust. Install it from https://rustup.rs and try again.');
  }
  if (result.exitCode != 0) {
    if (optional) return null;
    throw ProcessException(tool, arguments, '${result.stdout}\n${result.stderr}', result.exitCode);
  }
  return result.stdout as String;
}
