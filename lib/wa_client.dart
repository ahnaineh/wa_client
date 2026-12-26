/// WhatsApp for Dart and Flutter, on every platform.
///
/// Start with [WhatsApp.open].
library;

import 'src/browser.dart' if (dart.library.ffi) 'src/native.dart';
import 'src/rust/api/client.dart';
import 'src/rust/frb_generated.dart';

export 'src/names.dart';
export 'src/rust/api/business.dart';
export 'src/rust/api/calls.dart';
export 'src/rust/api/channels.dart';
export 'src/rust/api/chats.dart';
export 'src/rust/api/client.dart';
export 'src/rust/api/communities.dart';
export 'src/rust/api/contacts.dart';
export 'src/rust/api/error.dart';
export 'src/rust/api/events.dart';
export 'src/rust/api/groups.dart';
export 'src/rust/api/labels.dart';
export 'src/rust/api/message.dart';
export 'src/rust/api/messages.dart';
export 'src/rust/api/profile.dart';
export 'src/rust/api/status.dart';

abstract final class WhatsApp {
  static Future<void>? _loading;

  /// Loads the engine. [open] does this for you.
  ///
  /// A plain Dart web app (without Flutter) must serve the package's `web/`
  /// files itself, and name their folder in [webFolder], such as `/engine/`.
  static Future<void> load({String? webFolder}) => _loading ??= _load(webFolder);

  static Future<void> _load(String? webFolder) async {
    try {
      await RustLib.init(externalLibrary: await openLibrary(webFolder));
    } catch (_) {
      _loading = null;
      rethrow;
    }
  }

  /// Opens a login, or makes room for a new one. Listen to [WaClient.events],
  /// then call [WaClient.connect].
  ///
  /// [storage] is the path of a database file, or a name in a browser. Only one
  /// client at a time may use it. Keep the file as safe as a password: whoever
  /// has it can read and write as you.
  ///
  /// [deviceName] and [deviceKind] are what the phone shows under "Linked devices".
  /// [history] is how much of your chats the phone sends after linking. With [appearOnline] you
  /// are online as soon as the client connects; your phone stays quiet while you are.
  static Future<WaClient> open({
    required String storage,
    String? deviceName,
    DeviceKind deviceKind = DeviceKind.chrome,
    HistoryAmount history = HistoryAmount.recent,
    bool appearOnline = true,
    TestServer? testServer,
  }) async {
    await load();
    return WaClient.open(
      config: WaConfig(
        storage: storage,
        deviceName: deviceName,
        deviceKind: deviceKind,
        history: history,
        appearOnline: appearOnline,
        testServer: testServer,
      ),
    );
  }
}
