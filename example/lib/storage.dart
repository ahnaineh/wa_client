import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';

/// Returns where the WhatsApp login database is stored on this platform.
///
/// On the web, `wa_client` expects a plain store name; on mobile and desktop it
/// expects a file path.
Future<String> defaultStoragePath() async {
  if (kIsWeb) return 'wa_client_example';
  final supportDir = await getApplicationSupportDirectory();
  return '${supportDir.path}/wa_client.db';
}
