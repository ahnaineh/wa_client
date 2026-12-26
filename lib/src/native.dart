import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart' show ExternalLibrary;

@Native<Pointer<Utf8> Function()>(symbol: 'wa_client_library_path')
external Pointer<Utf8> _libraryPath();

/// The bridge wants to open the library itself, but only Dart's build hooks know
/// where it is. So we let the library tell.
Future<ExternalLibrary> openLibrary(String? _) async {
  final path = _libraryPath();
  if (path == nullptr) throw StateError('the wa_client library does not know its own path');
  if (Platform.isIOS || Platform.isMacOS) {
    // It may be part of the app itself, which cannot be opened by path.
    final process = ExternalLibrary.process(iKnowHowToUseIt: true);
    if (process.ffiDynamicLibrary.providesSymbol('frb_get_rust_content_hash')) return process;
  }
  return ExternalLibrary.open(path.toDartString());
}
