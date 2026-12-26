import 'package:wa_client/wa_client.dart';

enum ConnectionPhase { starting, unlinked, pairing, connected, reconnecting, loggedOut, stopped }

enum DeliveryStatus { sent, delivered, read }

enum BannerTone { info, warning, error }

enum BannerAction { reconnect, relink }

class StatusBanner {
  const StatusBanner(this.message, this.tone, {this.actionLabel, this.action});
  final String message;
  final BannerTone tone;
  final String? actionLabel;
  final BannerAction? action;
}

class MessageItem {
  MessageItem({required this.message, this.status = DeliveryStatus.sent}) : content = message.content;

  final Message message;
  MessageContent content;
  DeliveryStatus status;
  bool edited = false;
  bool deleted = false;
  final reactions = <String, String>{};

  MessageKey get key => message.key;
  DateTime get timestamp => message.timestamp;
  bool get fromMe => message.key.fromMe;

  Map<String, int> get reactionCounts {
    final counts = <String, int>{};
    for (final emoji in reactions.values) {
      counts[emoji] = (counts[emoji] ?? 0) + 1;
    }
    return counts;
  }
}

class ChatThread {
  ChatThread({required this.id, this.name, this.unreadCount = 0, this.lastActivity});

  final String id;
  String? name;
  int unreadCount;
  DateTime? lastActivity;
  final messages = <MessageItem>[];

  bool get isGroup => id.endsWith('@g.us');
  MessageItem? get lastMessage => messages.isEmpty ? null : messages.last;
}

enum ActiveCallPhase { ringingOut, connecting, connected }

class ActiveCall {
  const ActiveCall({
    required this.callId,
    required this.peerId,
    required this.phase,
    this.isMuted = false,
    this.peerMuted = false,
    this.connectedAt,
    this.troubleMessage,
  });

  final String callId;
  final String peerId;
  final ActiveCallPhase phase;
  final bool isMuted;
  final bool peerMuted;
  final DateTime? connectedAt;
  final String? troubleMessage;

  ActiveCall copyWith({
    ActiveCallPhase? phase,
    bool? isMuted,
    bool? peerMuted,
    DateTime? connectedAt,
    String? troubleMessage,
  }) => ActiveCall(
    callId: callId,
    peerId: peerId,
    phase: phase ?? this.phase,
    isMuted: isMuted ?? this.isMuted,
    peerMuted: peerMuted ?? this.peerMuted,
    connectedAt: connectedAt ?? this.connectedAt,
    troubleMessage: troubleMessage ?? this.troubleMessage,
  );
}

String? normalizeChatAddress(String input) {
  final trimmed = input.trim();
  if (trimmed.isEmpty) return null;
  if (trimmed.contains('@')) return trimmed;
  final digits = trimmed.replaceAll(RegExp(r'[^0-9]'), '');
  return digits.length < 6 ? null : '$digits@s.whatsapp.net';
}

String formatJid(String jid) {
  final local = jid.split('@').first.split(':').first;
  return jid.endsWith('@s.whatsapp.net') && RegExp(r'^[0-9]{7,}$').hasMatch(local)
      ? '+$local'
      : local.isEmpty
      ? jid
      : local;
}

String formatPairingCode(String raw) {
  final c = raw.trim().toUpperCase();
  return c.length == 8 && !c.contains('-') ? '${c.substring(0, 4)}-${c.substring(4)}' : c;
}

String formatWaError(WaException error) {
  final code = error.code == null ? '' : ' (code ${error.code})';
  return switch (error.kind) {
    WaErrorKind.invalidInput => 'Invalid input: ${error.message}',
    WaErrorKind.notConnected => 'Not connected to WhatsApp. Try again once reconnected.',
    WaErrorKind.timeout => 'WhatsApp did not answer in time. Please try again.',
    WaErrorKind.rejected => 'WhatsApp refused the request: ${error.message}$code',
    WaErrorKind.media => 'Media transfer failed: ${error.message}$code',
    WaErrorKind.other => error.message.isEmpty ? 'Something went wrong$code.' : '${error.message}$code',
  };
}

String formatCallEnd(CallEnd reason, String? detail) {
  final base = switch (reason) {
    CallEnd.hungUp => 'Call ended',
    CallEnd.hungUpByPeer => 'The other person hung up',
    CallEnd.declined => 'Call declined',
    CallEnd.busy => 'The other person is on another call',
    CallEnd.notAnswered => 'No answer',
    CallEnd.failed => 'Call failed',
  };
  return detail == null || detail.trim().isEmpty ? base : '$base: $detail';
}

String formatMessagePreview(MessageContent content) => switch (content) {
  TextContent(:final text) => text,
  ImageContent(:final caption) => caption?.isNotEmpty == true ? 'Photo: $caption' : 'Photo',
  VideoContent(:final caption) => caption?.isNotEmpty == true ? 'Video: $caption' : 'Video',
  AudioContent(:final voice) => voice ? 'Voice message' : 'Audio',
  DocumentContent(:final fileName, :final title) => 'File: ${fileName ?? title ?? 'Document'}',
  StickerContent() || StickerPackContent() => 'Sticker',
  LocationContent(:final location) => location.name != null ? 'Location: ${location.name}' : 'Location',
  ContactsContent(:final contacts) => contacts.length == 1 ? 'Contact: ${contacts.single.name}' : '${contacts.length} contacts',
  PollContent(:final poll) => 'Poll: ${poll.question}',
  DeletedContent() => 'This message was deleted',
  EditContent(:final content) => formatMessagePreview(content),
  CallLogContent(:final missed) => missed ? 'Missed call' : 'Call',
  _ => 'Unsupported message',
};

String formatBytes(int bytes) => bytes < 1024
    ? '$bytes B'
    : bytes < 1024 * 1024
    ? '${(bytes / 1024).toStringAsFixed(1)} KB'
    : '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';

String formatTime(DateTime t) {
  final l = t.toLocal();
  return '${l.hour.toString().padLeft(2, '0')}:${l.minute.toString().padLeft(2, '0')}';
}

String formatDuration(Duration d) {
  final s = d.inSeconds.clamp(0, 359999);
  return '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';
}
