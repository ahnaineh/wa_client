import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:wa_client/wa_client.dart';

import 'call_audio.dart';
import 'call_controller.dart';
import 'chat_state.dart';
import 'models.dart';
import 'storage.dart';

typedef ClientOpener = Future<WaClient> Function(String storage);
typedef StorageResolver = Future<String> Function();

/// Owns the [WaClient] lifecycle, linking, connection banners, and event routing.
class SessionState extends ChangeNotifier {
  SessionState({ClientOpener? openClient, StorageResolver? resolveStorage, CallAudio? callAudio})
    : _openClient = openClient ?? _defaultOpenClient,
      _resolveStorage = resolveStorage ?? defaultStoragePath {
    chats = ChatState(onNotice: _setNotice);
    calls = CallController(onNotice: _setNotice, displayName: chats.displayName, audio: callAudio);
  }

  final ClientOpener _openClient;
  final StorageResolver _resolveStorage;
  late final ChatState chats;
  late final CallController calls;

  WaClient? _client;
  StreamSubscription<WaEvent>? _eventsSub;
  Future<void>? _pendingClose;

  ConnectionPhase phase = ConnectionPhase.starting;
  Me? me;
  String? qrCode;
  String? pairingCode;
  bool requestingPairingCode = false;
  String? linkingError;
  StatusBanner? banner;
  String? notice;
  bool _starting = false;
  bool _loggingOut = false;
  bool _disposed = false;

  static Future<WaClient> _defaultOpenClient(String storage) => WhatsApp.open(
    storage: storage,
    deviceName: 'wa_client example',
    deviceKind: kIsWeb ? DeviceKind.chrome : DeviceKind.desktop,
  );

  bool get isLinked => me != null && phase != ConnectionPhase.unlinked && phase != ConnectionPhase.loggedOut;
  bool get isConnected => phase == ConnectionPhase.connected;

  void clearNotice() {
    if (notice == null) return;
    notice = null;
    _notify();
  }

  Future<void> start() async {
    if (_starting || _disposed) return;
    _starting = true;
    phase = ConnectionPhase.starting;
    linkingError = banner = null;
    _notify();
    try {
      await _pendingClose;
      await _closeClient();
      final client = await _openClient(await _resolveStorage());
      if (_disposed) {
        await client.close();
        return;
      }
      _client = client;
      me = client.me;
      phase = me == null ? ConnectionPhase.unlinked : ConnectionPhase.reconnecting;
      _syncChildren();
      _eventsSub = client.events().listen(
        applyEvent,
        onError: (Object e) => _setNotice(e is WaException ? formatWaError(e) : '$e'),
      );
      _notify();
      await client.connect();
    } on WaException catch (e) {
      _failStart(formatWaError(e));
    } catch (e) {
      _failStart('Could not start WhatsApp client: $e');
    } finally {
      _starting = false;
    }
  }

  /// A client connects once, so fresh codes need a new one.
  Future<void> retryLinking() {
    qrCode = pairingCode = null;
    return start();
  }

  /// Phones end connections of apps in the background; a clean pause loses nothing.
  Future<void> pause() async {
    if (!calls.isInCall) await _client?.pause();
  }

  void resume() => _client?.resume();

  Future<void> requestPairingCode(String phoneNumber) async {
    if (requestingPairingCode) return;
    final trimmed = phoneNumber.trim();
    final client = _client;
    if (trimmed.isEmpty || client == null) {
      linkingError = trimmed.isEmpty ? 'Enter your phone number with country code.' : 'Client is not ready yet.';
      return _notify();
    }
    requestingPairingCode = true;
    linkingError = null;
    _notify();
    try {
      pairingCode = await client.requestPairingCode(phoneNumber: trimmed);
    } on WaException catch (e) {
      linkingError = formatWaError(e);
    } finally {
      requestingPairingCode = false;
      _notify();
    }
  }

  Future<void> reconnect() async {
    final client = _client;
    if (client == null || phase == ConnectionPhase.stopped || phase == ConnectionPhase.loggedOut) return start();
    try {
      banner = const StatusBanner('Reconnecting to WhatsApp…', BannerTone.info);
      _notify();
      await client.reconnect();
    } on WaException catch (e) {
      _setNotice(formatWaError(e));
    }
  }

  Future<void> logout() async {
    if (_loggingOut) return;
    _loggingOut = true;
    try {
      await calls.reset();
      final client = _client;
      if (client != null) {
        try {
          await client.logout();
        } on WaException catch (e) {
          _setNotice(formatWaError(e));
          return;
        }
      }
      await _closeClient();
      _resetLocalState();
      await start();
    } finally {
      _loggingOut = false;
    }
  }

  @visibleForTesting
  void applyEvent(WaEvent event) {
    switch (event) {
      case QrCodeEvent(:final code):
        qrCode = code;
        linkingError = null;
        if (phase != ConnectionPhase.connected) phase = ConnectionPhase.unlinked;
        _notify();
      case PairingCodeEvent(:final code):
        pairingCode = code;
        linkingError = null;
        _notify();
      case PairingFailedEvent(:final reason):
        linkingError = 'Linking failed: $reason';
        qrCode = pairingCode = null;
        phase = ConnectionPhase.unlinked;
        _notify();
      case PairedEvent(:final id, :final lid):
        me ??= Me(id: id, lid: lid, name: formatJid(id));
        qrCode = pairingCode = linkingError = null;
        phase = ConnectionPhase.pairing;
        _syncChildren();
        _notify();
      case ConnectedEvent():
        me = _client?.me ?? me;
        phase = ConnectionPhase.connected;
        qrCode = pairingCode = linkingError = banner = null;
        _syncChildren();
        _notify();
      case DisconnectedEvent(:final reason) when isLinked:
        _setStopped(ConnectionPhase.reconnecting, StatusBanner('Connection lost ($reason). Reconnecting…', BannerTone.warning, actionLabel: 'Reconnect now', action: BannerAction.reconnect));
      case LoggedOutEvent(:final reason, :final message) when !_loggingOut:
        final detail = message?.trim().isNotEmpty == true ? message! : reason;
        _pendingClose = _finishExternalLogout();
        _resetLocalState();
        _setStopped(ConnectionPhase.loggedOut, StatusBanner('Logged out: $detail. Link this device again to continue.', BannerTone.error, actionLabel: 'Link again', action: BannerAction.relink));
      case BannedEvent(:final reason, :final seconds):
        _setStopped(ConnectionPhase.stopped, StatusBanner('Account temporarily restricted ($reason) for ${(seconds / 60).ceil()} min.', BannerTone.error));
      case ClientOutdatedEvent():
        _setStopped(ConnectionPhase.stopped, const StatusBanner('WhatsApp no longer accepts this version of wa_client.', BannerTone.error));
      case ReplacedEvent():
        _setStopped(ConnectionPhase.stopped, const StatusBanner('Another client took over this login.', BannerTone.warning, actionLabel: 'Reconnect', action: BannerAction.reconnect));
      case StoppedEvent(:final reason) when phase != ConnectionPhase.loggedOut:
        _setStopped(ConnectionPhase.stopped, banner ?? StatusBanner('Connection stopped ($reason).', BannerTone.warning, actionLabel: 'Reconnect', action: BannerAction.reconnect));
      case MessageEvent(:final message):
        chats.ingestMessage(message, isHistory: false);
      case ReceiptEvent(:final receipt):
        chats.applyReceipt(receipt);
      case HistoryEvent(:final history):
        chats.ingestHistory(history);
      case ContactChangedEvent(:final id, :final name, :final firstName, :final removed):
        chats.updateName(id, name ?? firstName, removed: removed);
      case OwnNameChangedEvent(:final name) when me != null:
        me = me!.copyWith(name: name);
        _syncChildren();
        _notify();
      case GroupChangedEvent(:final group):
        if (group.kind case GroupRenamed(:final name)) chats.updateName(group.group, name);
      case CallChangedEvent(:final call):
        calls.applyCallChange(call);
      case DisconnectedEvent() || LoggedOutEvent() || StoppedEvent() || OwnNameChangedEvent() || CaughtUpEvent() || MessageAcceptedEvent() || MessageUnreadableEvent() || MessageStarredEvent() || MessageDeletedForMeEvent() || TypingEvent() || PresenceChangedEvent() || PictureChangedEvent() || AboutChangedEvent() || NumberChangedEvent() || DefaultDisappearingChangedEvent() || DevicesChangedEvent() || SecurityCodeChangedEvent() || ChatChangedEvent() || LabelChangedEvent() || LabelAssignedEvent() || QuickReplyChangedEvent() || ChannelUpdatedEvent() || OtherEvent():
        break;
    }
  }

  Future<void> _finishExternalLogout() async {
    await calls.reset();
    await _closeClient();
  }

  Future<void> _closeClient() async {
    final (sub, client) = (_eventsSub, _client);
    _eventsSub = null;
    _client = null;
    _syncChildren();
    await sub?.cancel();
    if (client != null) {
      try {
        await client.close();
      } catch (_) {}
    }
  }

  void _resetLocalState() {
    me = qrCode = pairingCode = linkingError = null;
    chats.clear();
    _syncChildren();
  }

  void _setStopped(ConnectionPhase next, StatusBanner status) {
    phase = next;
    banner = status;
    _syncChildren();
    _notify();
  }

  void _syncChildren() {
    chats.bindClient(client: _client, me: me, connected: isConnected);
    calls.bindClient(_client);
  }

  void _failStart(String text) {
    linkingError = text;
    _setStopped(ConnectionPhase.stopped, StatusBanner(text, BannerTone.error, actionLabel: 'Retry', action: BannerAction.reconnect));
  }

  void _setNotice(String message) {
    notice = message;
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    unawaited(_closeClient());
    calls.dispose();
    chats.dispose();
    super.dispose();
  }
}
