import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart' show ExternalLibrary, ExternalLibraryLoaderConfig, loadExternalLibrary;

/// [folder] holds `wa_client_core.js` and `wa_client_core_bg.wasm`.
Future<ExternalLibrary> openLibrary(String? folder) async => await loadExternalLibrary(
  ExternalLibraryLoaderConfig(stem: 'wa_client_core', ioDirectory: null, webPrefix: switch (folder) {
      null => 'assets/packages/wa_client/web/',
      final it when it.isEmpty || it.endsWith('/') => it,
      final it => '$it/',
    },
  ),
);
