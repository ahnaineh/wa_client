import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:wa_client/wa_client.dart';

import 'call_audio.dart';
import 'models.dart';

/// Manages incoming and active voice calls, audio I/O, trouble banners, and end reasons.
class CallController extends ChangeNotifier {
  CallController({required this._onNotice, required this._displayName, this._audio});

  final void Function(String message) _onNotice;
  final String Function(String id) _displayName;
  CallAudio? _audio;

  WaClient? _client;
  Call? _activeCall;
  StreamSubscription<CallEvent>? _callEventsSub;
  Timer? _tickTimer;

  CallChange? incoming;
  ActiveCall? active;
  String? lastEndedMessage;
  bool isBusy = false;
  bool isMuting = false;
  bool isHangingUp = false;
  int _gen = 0;
  bool _disposed = false;

  bool get isInCall => isBusy || active != null;

  void bindClient(WaClient? client) => _client = client;

  void dismissLastEnded() {
    if (lastEndedMessage == null) return;
    lastEndedMessage = null;
    _notify();
  }

  Future<void> startVoiceCall(String chatId) async {
    final client = _client;
    if (isInCall || _activeCall != null) return;
    if (client == null) return _onNotice('Not connected to WhatsApp right now.');
    await _beginCall(
      peerId: chatId,
      outgoing: true,
      open: () => chatId.endsWith('@g.us')
          ? client.calls.startInGroup(group: chatId, video: false)
          : client.calls.start(to: chatId, video: false),
    );
  }

  Future<void> answerIncoming() async {
    final client = _client;
    final ringing = incoming;
    if (isBusy || client == null || ringing == null || _activeCall != null) return;
    incoming = null;
    await _beginCall(
      peerId: ringing.group ?? ringing.from,
      outgoing: false,
      open: () => client.calls.answer(callId: ringing.callId, video: false),
    );
  }

  Future<void> _beginCall({required String peerId, required bool outgoing, required Future<Call> Function() open}) async {
    isBusy = true;
    lastEndedMessage = null;
    final gen = ++_gen;
    // Start audio output inside the user tap so browsers allow playback.
    final audio = _audio ??= CallAudio();
    final outWarn = audio.preparePlayback();
    _notify();

    try {
      final call = await open();
      if (gen != _gen || _disposed) {
        unawaited(call.hangUp().catchError((Object _) {}));
        await audio.stop();
        return;
      }
      _activeCall = call;
      active = ActiveCall(
        callId: call.id,
        peerId: peerId,
        phase: call.isConnected ? ActiveCallPhase.connected : outgoing ? ActiveCallPhase.ringingOut : ActiveCallPhase.connecting,
        isMuted: call.isMuted,
        connectedAt: call.isConnected ? DateTime.now() : null,
        troubleMessage: outWarn,
      );
      if (call.isConnected) _startTicker();
      await _callEventsSub?.cancel();
      if (gen != _gen || _disposed) return;
      _callEventsSub = call.events().listen(
        applyCallEvent,
        onError: (Object e) => _onNotice(e is WaException ? formatWaError(e) : '$e'),
        onDone: () {
          if (gen == _gen && active != null) unawaited(_teardown());
        },
      );
      _notify();

      final audioWarn = await audio.start(
        call,
        isMuted: () => active?.isMuted ?? false,
        onWarning: (msg) {
          active = active?.copyWith(troubleMessage: msg);
          _notify();
        },
      );
      if (gen != _gen || _disposed) {
        await audio.stop();
      } else if (audioWarn != null && active != null) {
        active = active!.copyWith(troubleMessage: audioWarn);
      }
    } on WaException catch (e) {
      await audio.stop();
      _onNotice(formatWaError(e));
    } finally {
      isBusy = false;
      _notify();
    }
  }

  Future<void> declineIncoming() async {
    final client = _client;
    final ringing = incoming;
    if (isBusy || client == null || ringing == null) return;
    isBusy = true;
    incoming = null;
    _notify();
    try {
      await client.calls.decline(callId: ringing.callId);
      lastEndedMessage = 'Call declined';
    } on WaException catch (e) {
      _onNotice(formatWaError(e));
    } finally {
      isBusy = false;
      _notify();
    }
  }

  Future<void> toggleMute() async {
    final call = _activeCall;
    final view = active;
    if (isMuting || call == null || view == null) return;
    isMuting = true;
    _notify();
    try {
      await call.setMuted(muted: !view.isMuted);
      active = active?.copyWith(isMuted: !view.isMuted);
    } on WaException catch (e) {
      _onNotice(formatWaError(e));
    } finally {
      isMuting = false;
      _notify();
    }
  }

  Future<void> hangUp() async {
    if (isHangingUp) return;
    final call = _activeCall;
    if (call == null) {
      if (active != null) {
        lastEndedMessage = 'Call ended';
        await _teardown();
      }
      return;
    }
    isHangingUp = true;
    _notify();
    try {
      await call.hangUp();
    } on WaException catch (e) {
      _onNotice(formatWaError(e));
      await _teardown();
    } finally {
      isHangingUp = false;
      _notify();
    }
  }

  void applyCallChange(CallChange call) {
    if (incoming?.callId == call.callId && call.state != CallState.ringing) incoming = null;
    switch (call.state) {
      case CallState.ringing when active == null:
        incoming = call;
        lastEndedMessage = null;
      case CallState.ringing || CallState.accepted:
        break;
      case CallState.rejected:
        if (active?.callId != call.callId) lastEndedMessage = 'Call declined';
      case CallState.missed:
        lastEndedMessage = 'Missed call from ${_displayName(call.group ?? call.from)}';
      case CallState.answeredElsewhere:
        lastEndedMessage = 'Call answered on another device';
      case CallState.rejectedElsewhere:
        lastEndedMessage = 'Call declined on another device';
      case CallState.ended:
        if (active?.callId != call.callId) {
          lastEndedMessage = call.reason?.isNotEmpty == true ? 'Call ended (${call.reason})' : 'Call ended';
        }
    }
    _notify();
  }

  @visibleForTesting
  void applyCallEvent(CallEvent event) {
    final current = active;
    switch (event) {
      case CallConnected() when current != null:
        active = current.copyWith(phase: ActiveCallPhase.connected, connectedAt: current.connectedAt ?? DateTime.now());
        _startTicker();
        _notify();
      case CallMuteChanged(:final muted) when current != null:
        active = current.copyWith(peerMuted: muted);
        _notify();
      case CallTrouble(:final message) when current != null:
        active = current.copyWith(troubleMessage: message);
        _notify();
      case CallVideoRequested() when current != null:
        active = current.copyWith(troubleMessage: 'The other person requested video (voice only here).');
        _notify();
      case CallEnded(:final reason, :final message):
        if (incoming?.callId == current?.callId) incoming = null;
        lastEndedMessage = formatCallEnd(reason, message);
        unawaited(_teardown());
      case CallConnected() || CallMuteChanged() || CallTrouble() || CallVideoRequested() || CallVideoChanged() || CallKeyframeNeeded() || CallParticipantsChanged() || CallWaitingRoomChanged() || CallHandRaised() || CallScreenShared() || CallReacted():
        break;
    }
  }

  @visibleForTesting
  void setActiveCallForTest(ActiveCall call) {
    if (incoming?.callId == call.callId) incoming = null;
    active = call;
    _notify();
  }

  Future<void> reset() async {
    incoming = lastEndedMessage = null;
    final call = _activeCall;
    await _teardown();
    if (call != null) {
      try {
        await call.hangUp();
      } catch (_) {}
    }
  }

  Future<void> _teardown() async {
    _gen++;
    _tickTimer?.cancel();
    _tickTimer = null;
    _activeCall = null;
    active = null;
    isHangingUp = isMuting = false;
    final sub = _callEventsSub;
    _callEventsSub = null;
    _notify();
    await sub?.cancel();
    await _audio?.stop();
  }

  void _startTicker() {
    _tickTimer?.cancel();
    _tickTimer = Timer.periodic(const Duration(seconds: 1), (_) => _notify());
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _gen++;
    _tickTimer?.cancel();
    unawaited(_callEventsSub?.cancel());
    unawaited(_audio?.dispose());
    super.dispose();
  }
}
