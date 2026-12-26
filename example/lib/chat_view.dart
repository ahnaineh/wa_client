import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'call_controller.dart';
import 'chat_state.dart';
import 'message_bubble.dart';
import 'models.dart';

const _quickReactions = ['👍', '❤️', '😂', '😮', '😢', '🙏'];

class ChatView extends StatefulWidget {
  const ChatView({
    super.key,
    required this.chats,
    required this.calls,
    required this.chat,
    this.showBackButton = false,
    this.onBack,
  });

  final ChatState chats;
  final CallController calls;
  final ChatThread chat;
  final bool showBackButton;
  final VoidCallback? onBack;

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  final _textController = TextEditingController();
  final _inputFocus = FocusNode();
  bool _picking = false;

  bool get _busy => widget.chats.isSending || _picking;

  @override
  void dispose() {
    _textController.dispose();
    _inputFocus.dispose();
    super.dispose();
  }

  Future<void> _sendText() async {
    final text = _textController.text.trim();
    if (_busy || text.isEmpty) return;
    _textController.clear();
    await widget.chats.sendText(text);
    _inputFocus.requestFocus();
  }

  Future<void> _pickAndSend(FileType type) async {
    if (_busy) return;
    setState(() => _picking = true);
    try {
      final picked = await FilePicker.pickFile(type: type);
      if (picked == null) return;
      final caption = _textController.text.trim();
      _textController.clear();
      final clean = caption.isEmpty ? null : caption;
      if (type == FileType.image) {
        await widget.chats.sendImage(bytes: await picked.readAsBytes(), caption: clean);
      } else {
        final path = kIsWeb ? null : picked.path;
        await widget.chats.sendDocument(
          fileName: picked.name,
          filePath: path,
          bytes: path == null ? await picked.readAsBytes() : null,
          caption: clean,
        );
      }
    } finally {
      if (mounted) setState(() => _picking = false);
    }
  }

  void _showActions(MessageItem item) {
    if (item.deleted) return;
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) {
        final myEmoji = widget.chats.myReactionOn(item);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Wrap(
                  spacing: 8,
                  children: [
                    for (final emoji in _quickReactions)
                      ChoiceChip(
                        label: Text(emoji, style: const TextStyle(fontSize: 20)),
                        selected: myEmoji == emoji,
                        onSelected: (_) {
                          Navigator.pop(sheetContext);
                          unawaited(widget.chats.reactToMessage(item, emoji));
                        },
                      ),
                  ],
                ),
                ListTile(
                  leading: const Icon(Icons.reply),
                  title: const Text('Reply'),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    widget.chats.setReplyingTo(item);
                    _inputFocus.requestFocus();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildReplyBar(BuildContext context, MessageItem target) {
    final colors = Theme.of(context).colorScheme;
    final sender = target.fromMe ? 'You' : widget.chats.displayName(target.key.sender ?? target.key.chat);
    return Container(
      color: colors.surfaceContainerLow,
      padding: const EdgeInsets.fromLTRB(14, 8, 8, 8),
      child: Row(
        children: [
          Container(width: 3, height: 32, color: colors.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Replying to $sender', style: Theme.of(context).textTheme.labelMedium?.copyWith(color: colors.primary)),
                Text(formatMessagePreview(target.content), maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          IconButton(tooltip: 'Cancel reply', onPressed: () => widget.chats.setReplyingTo(null), icon: const Icon(Icons.close, size: 18)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final chats = widget.chats;
    final calls = widget.calls;
    final chat = widget.chat;
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        Material(
          color: colors.surfaceContainerLow,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              children: [
                if (widget.showBackButton)
                  IconButton(tooltip: 'Back to chats', onPressed: widget.onBack, icon: const Icon(Icons.arrow_back)),
                const SizedBox(width: 4),
                CircleAvatar(
                  radius: 18,
                  backgroundColor: colors.primaryContainer,
                  foregroundColor: colors.onPrimaryContainer,
                  child: Icon(chat.isGroup ? Icons.group_outlined : Icons.person_outline, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(chats.displayName(chat.id), maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.titleMedium),
                      Text(chat.isGroup ? 'Group chat' : formatJid(chat.id), maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant)),
                    ],
                  ),
                ),
                ListenableBuilder(
                  listenable: calls,
                  builder: (context, _) => IconButton(
                    tooltip: 'Start voice call',
                    onPressed: chats.isConnected && !calls.isBusy && calls.active == null ? () => calls.startVoiceCall(chat.id) : null,
                    icon: const Icon(Icons.call_outlined),
                  ),
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: chat.messages.isEmpty
              ? Center(child: Text('No messages yet. Say hello!', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant)))
              : ListView.builder(
                  reverse: true,
                  padding: const EdgeInsets.all(12),
                  itemCount: chat.messages.length,
                  itemBuilder: (context, rev) {
                    final item = chat.messages[chat.messages.length - 1 - rev];
                    return MessageBubble(
                      chats: chats,
                      chat: chat,
                      item: item,
                      onActions: () => _showActions(item),
                      onToggleReaction: (emoji) => chats.reactToMessage(item, emoji),
                    );
                  },
                ),
        ),
        if (chats.replyingTo != null) _buildReplyBar(context, chats.replyingTo!),
        const Divider(height: 1),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                IconButton(tooltip: 'Send picture', onPressed: chats.isConnected && !_busy ? () => _pickAndSend(FileType.image) : null, icon: const Icon(Icons.photo_outlined)),
                IconButton(tooltip: 'Send file', onPressed: chats.isConnected && !_busy ? () => _pickAndSend(FileType.any) : null, icon: const Icon(Icons.attach_file)),
                Expanded(
                  child: TextField(
                    controller: _textController,
                    focusNode: _inputFocus,
                    minLines: 1,
                    maxLines: 5,
                    textInputAction: TextInputAction.send,
                    decoration: InputDecoration(
                      hintText: chats.isConnected ? 'Type a message' : 'Waiting for connection…',
                      filled: true,
                      fillColor: colors.surfaceContainerHigh,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                    ),
                    onSubmitted: (_) => _sendText(),
                  ),
                ),
                const SizedBox(width: 6),
                IconButton.filled(
                  tooltip: 'Send',
                  onPressed: chats.isConnected && !_busy ? _sendText : null,
                  icon: _busy
                      ? SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: colors.onPrimary))
                      : const Icon(Icons.send_rounded),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
