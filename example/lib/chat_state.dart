import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:wa_client/wa_client.dart';

import 'models.dart';

/// In-memory chats, messages, unread counts, reactions, delivery ticks, and image cache.
class ChatState extends ChangeNotifier {
  ChatState({required this._onNotice});

  final void Function(String message) _onNotice;
  WaClient? _client;
  Me? _me;
  bool isConnected = false;
  bool _disposed = false;

  final _chats = <String, ChatThread>{};
  final _names = <String, String>{};
  /// A person has two addresses: by number and by private id. Their chat is kept under the first
  /// one seen, and this leads there from the other.
  final _sameChat = <String, String>{};
  final _mediaBytes = <String, Uint8List>{};
  final _downloading = <String>{};
  final _mediaErrors = <String, String>{};

  String? selectedChatId;
  MessageItem? replyingTo;
  bool isSending = false;

  ChatThread? get selectedChat => selectedChatId == null ? null : _chats[selectedChatId];

  List<ChatThread> get chats => _chats.values.toList()
    ..sort((a, b) {
      final at = a.lastActivity ?? a.lastMessage?.timestamp;
      final bt = b.lastActivity ?? b.lastMessage?.timestamp;
      if (at != null && bt != null) return bt.compareTo(at);
      if (at != null || bt != null) return at != null ? -1 : 1;
      return displayName(a.id).toLowerCase().compareTo(displayName(b.id).toLowerCase());
    });

  void bindClient({WaClient? client, Me? me, required bool connected}) {
    _client = client;
    _me = me;
    isConnected = connected;
    _notify();
  }

  String displayName(String id) {
    final name = _chats[id]?.name ?? _names[id];
    return name != null && name.trim().isNotEmpty ? name : formatJid(id);
  }

  String? myReactionOn(MessageItem item) {
    for (final id in <String>{if (_me != null) _me!.id, if (_me?.lid != null) _me!.lid!, 'me'}) {
      if (item.reactions[id]?.isNotEmpty == true) return item.reactions[id];
    }
    return null;
  }

  Uint8List? mediaBytesFor(String id) => _mediaBytes[id];
  bool isDownloadingMedia(String id) => _downloading.contains(id);
  String? mediaErrorFor(String id) => _mediaErrors[id];
  void setReplyingTo(MessageItem? item) { replyingTo = item; _notify(); }

  void selectChat(String? chatId) {
    if (selectedChatId == chatId) return;
    selectedChatId = chatId;
    replyingTo = null;
    if (chatId != null && _chats[chatId] != null) {
      _chats[chatId]!.unreadCount = 0;
      unawaited(_markRead(_chats[chatId]!));
    }
    _notify();
  }

  String? openChatByInput(String raw) {
    final address = normalizeChatAddress(raw);
    if (address == null) return 'Enter a phone number with country code, or a WhatsApp ID.';
    selectChat(_ensureChat(address).id);
    return null;
  }

  Future<void> sendText(String text) =>
      isSending || text.trim().isEmpty || selectedChatId == null
          ? Future<void>.value()
          : _send(selectedChatId!, Outgoing.text(text: text.trim()));

  Future<void> sendImage({required Uint8List bytes, String? caption}) async {
    if (isSending || selectedChatId == null) return;
    final sent = await _send(selectedChatId!, Outgoing.image(source: MediaSource.bytes(bytes: bytes), caption: caption));
    if (sent != null) {
      _mediaBytes[sent.key.id] = bytes;
      _notify();
    }
  }

  Future<void> sendDocument({required String fileName, Uint8List? bytes, String? filePath, String? caption}) async {
    if (isSending || selectedChatId == null) return;
    final source = !kIsWeb && filePath?.isNotEmpty == true
        ? MediaSource.file(path: filePath!)
        : bytes != null
        ? MediaSource.bytes(bytes: bytes)
        : null;
    if (source == null) return _onNotice('Could not read the selected file.');
    await _send(selectedChatId!, Outgoing.document(source: source, fileName: fileName, caption: caption));
  }

  Future<Message?> _send(String chatId, Outgoing content) async {
    final client = _client;
    if (client == null) {
      _onNotice('Not connected to WhatsApp right now.');
      return null;
    }
    final reply = replyingTo;
    isSending = true;
    _notify();
    try {
      final sent = await client.messages.send(
        to: chatId,
        content: content,
        options: reply == null ? null : SendOptions(replyTo: reply.message),
      );
      replyingTo = null;
      ingestMessage(sent, isHistory: false);
      return sent;
    } on WaException catch (e) {
      _onNotice(formatWaError(e));
      return null;
    } finally {
      isSending = false;
      _notify();
    }
  }

  Future<void> reactToMessage(MessageItem item, String emoji) async {
    final client = _client;
    if (client == null) return _onNotice('Not connected to WhatsApp right now.');
    final next = myReactionOn(item) == emoji ? '' : emoji;
    try {
      await client.messages.react(key: item.key, emoji: next);
      _setMyReaction(item, next);
      _notify();
    } on WaException catch (e) {
      _onNotice(formatWaError(e));
    }
  }

  Future<void> downloadImage(MessageItem item) async {
    final content = item.content;
    final client = _client;
    final id = item.key.id;
    if (content is! ImageContent || client == null || _mediaBytes.containsKey(id) || _downloading.contains(id)) return;
    _downloading.add(id);
    _mediaErrors.remove(id);
    _notify();
    try {
      _mediaBytes[id] = await client.messages.download(media: content.media);
    } on WaException catch (e) {
      _mediaErrors[id] = formatWaError(e);
    } finally {
      _downloading.remove(id);
      _notify();
    }
  }

  void ingestHistory(History history) {
    for (final p in history.names) {
      if (p.name.trim().isNotEmpty) _names.putIfAbsent(p.id, () => p.name);
    }
    for (final c in history.chats) {
      if (c.id == 'status@broadcast') continue;
      _learnAddress(c.id, c.otherId);
      final chat = _ensureChat(c.id);
      if (c.name?.trim().isNotEmpty == true) {
        chat.name = _names[c.id] = c.name!;
        if (c.otherId != null) _names[c.otherId!] = c.name!;
      }
      if (c.unread > chat.unreadCount) chat.unreadCount = c.unread;
      if (c.lastMessage != null && (chat.lastActivity == null || c.lastMessage!.isAfter(chat.lastActivity!))) chat.lastActivity = c.lastMessage;
    }
    final mutations = <Message>[];
    for (final m in history.messages) {
      m.content is ReactionContent || m.content is EditContent || m.content is DeletedContent ? mutations.add(m) : ingestMessage(m, isHistory: true);
    }
    for (final m in mutations) {
      ingestMessage(m, isHistory: true);
    }
    _notify();
  }

  void ingestMessage(Message msg, {required bool isHistory}) {
    if (msg.key.chat == 'status@broadcast') return;
    _learnAddress(msg.key.chat, msg.chatAlt);
    final senderName = msg.businessName ?? msg.pushName;
    if (!msg.key.fromMe && senderName?.trim().isNotEmpty == true) {
      _names.putIfAbsent(msg.key.sender ?? msg.key.chat, () => senderName!);
      if (!msg.key.chat.endsWith('@g.us')) _names.putIfAbsent(msg.key.chat, () => senderName!);
    }
    switch (msg.content) {
      case ReactionContent(:final target, :final emoji):
        final item = _findMessage(target.chat, target.id);
        if (item != null) {
          msg.key.fromMe
              ? _setMyReaction(item, emoji)
              : emoji.isEmpty
              ? item.reactions.remove(msg.key.sender ?? msg.key.chat)
              : item.reactions[msg.key.sender ?? msg.key.chat] = emoji;
        }
        if (!isHistory) _notify();
        return;
      case EditContent(:final target, :final content):
        _findMessage(target.chat, target.id)
          ?..content = content
          ..edited = true;
        if (!isHistory) _notify();
        return;
      case DeletedContent(:final target):
        _findMessage(target.chat, target.id)?.deleted = true;
        if (!isHistory) _notify();
        return;
      default:
        break;
    }

    final chat = _ensureChat(msg.key.chat);
    if (!chat.messages.any((m) => m.key.id == msg.key.id)) {
      chat.messages
        ..add(MessageItem(message: msg))
        ..sort((a, b) => a.timestamp.compareTo(b.timestamp));
      if (chat.lastActivity == null || msg.timestamp.isAfter(chat.lastActivity!)) chat.lastActivity = msg.timestamp;
      if (!isHistory && !msg.key.fromMe) selectedChatId == chat.id ? unawaited(_markRead(chat)) : chat.unreadCount++;
    }
    if (!isHistory) _notify();
  }

  void applyReceipt(Receipt receipt) {
    if (receipt.byMe) {
      if (receipt.kind == ReceiptKind.read) _chat(receipt.chat)?.unreadCount = 0;
    } else {
      final next = receipt.kind == ReceiptKind.delivered ? DeliveryStatus.delivered : DeliveryStatus.read;
      for (final id in receipt.messageIds) {
        final item = _findMessage(receipt.chat, id);
        if (item != null && item.fromMe && next.index > item.status.index) item.status = next;
      }
    }
    _notify();
  }

  void updateName(String id, String? name, {bool removed = false}) {
    if (removed) {
      _names.remove(id);
    } else if (name?.trim().isNotEmpty == true) {
      _chat(id)?.name = _names[id] = name!;
    }
    _notify();
  }

  void clear() {
    _chats.clear();
    _names.clear();
    _sameChat.clear();
    _mediaBytes.clear();
    _downloading.clear();
    _mediaErrors.clear();
    selectedChatId = replyingTo = null;
    isSending = false;
    _notify();
  }

  @visibleForTesting
  void cacheMediaForTest(String id, Uint8List bytes) { _mediaBytes[id] = bytes; _notify(); }

  void _setMyReaction(MessageItem item, String emoji) {
    final key = _me?.id ?? 'me';
    emoji.isEmpty ? (item.reactions..remove(key)..remove(_me?.lid)..remove('me')) : item.reactions[key] = emoji;
  }

  ChatThread? _chat(String id) => _chats[_sameChat[id] ?? id];

  ChatThread _ensureChat(String id) => _chat(id) ?? (_chats[id] = ChatThread(id: id, name: _names[id]));

  void _learnAddress(String id, String? other) {
    if (other == null || id == other || _sameChat[id] == other || _sameChat[other] == id) return;
    final kept = _chats.containsKey(other) ? other : id;
    final alias = kept == id ? other : id;
    _sameChat[alias] = kept;
    final double = _chats.remove(alias);
    if (double == null) return;
    final chat = _ensureChat(kept);
    chat
      ..name ??= double.name
      ..unreadCount += double.unreadCount;
    chat.messages
      ..addAll(double.messages)
      ..sort((a, b) => a.timestamp.compareTo(b.timestamp));
    if (selectedChatId == alias) selectedChatId = kept;
  }

  /// A receipt may name the chat by an address not seen yet, so any chat will do.
  MessageItem? _findMessage(String chatId, String id) => [?_chat(chatId), ..._chats.values]
      .expand((chat) => chat.messages)
      .where((message) => message.key.id == id)
      .firstOrNull;

  Future<void> _markRead(ChatThread chat) async {
    final client = _client;
    final keys = [for (final m in chat.messages) if (!m.fromMe) m.key];
    if (client == null || !isConnected || keys.isEmpty) return;
    try {
      await client.messages.markRead(keys: keys);
    } on WaException {
      // Retries the next time the chat opens.
    }
  }

  void _notify() { if (!_disposed) notifyListeners(); }

  @override
  void dispose() { _disposed = true; super.dispose(); }
}
