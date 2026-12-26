import 'dart:async';

import 'package:flutter/material.dart';
import 'package:wa_client/wa_client.dart';

import 'chat_state.dart';
import 'models.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({
    super.key,
    required this.chats,
    required this.chat,
    required this.item,
    required this.onActions,
    required this.onToggleReaction,
  });

  final ChatState chats;
  final ChatThread chat;
  final MessageItem item;
  final VoidCallback onActions;
  final ValueChanged<String> onToggleReaction;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final fromMe = item.fromMe;
    final fg = fromMe ? colors.onPrimaryContainer : colors.onSurface;
    final reactions = item.reactionCounts;
    final myEmoji = chats.myReactionOn(item);
    final more = IconButton(
      tooltip: 'Reply or react',
      visualDensity: VisualDensity.compact,
      onPressed: onActions,
      icon: Icon(Icons.more_vert, size: 18, color: colors.onSurfaceVariant),
    );

    return Align(
      alignment: fromMe ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            crossAxisAlignment: fromMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (fromMe && !item.deleted) more,
                  Flexible(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onLongPress: item.deleted ? null : onActions,
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
                        decoration: BoxDecoration(
                          color: fromMe ? colors.primaryContainer : colors.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (chat.isGroup && !fromMe)
                              Text(chats.displayName(item.key.sender ?? item.key.chat), style: Theme.of(context).textTheme.labelMedium?.copyWith(color: colors.primary, fontWeight: FontWeight.w600)),
                            if (item.message.quoted != null && !item.deleted) _buildQuote(context, item.message.quoted!, fg),
                            _buildBody(context, fg),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (item.edited && !item.deleted)
                                  Padding(
                                    padding: const EdgeInsets.only(right: 6),
                                    child: Text('edited', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: fg.withValues(alpha: 0.7), fontStyle: FontStyle.italic)),
                                  ),
                                Text(formatTime(item.timestamp), style: Theme.of(context).textTheme.labelSmall?.copyWith(color: fg.withValues(alpha: 0.7))),
                                if (fromMe) ...[
                                  const SizedBox(width: 4),
                                  _buildTick(colors),
                                ],
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (!fromMe && !item.deleted) more,
                ],
              ),
              if (reactions.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Wrap(
                    spacing: 4,
                    children: [
                      for (final e in reactions.entries)
                        ActionChip(
                          visualDensity: VisualDensity.compact,
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          backgroundColor: myEmoji == e.key ? colors.secondaryContainer : colors.surfaceContainerLow,
                          label: Text(e.value > 1 ? '${e.key} ${e.value}' : e.key),
                          onPressed: () => onToggleReaction(e.key),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuote(BuildContext context, QuotedMessage quoted, Color fg) {
    final colors = Theme.of(context).colorScheme;
    final sender = quoted.key.fromMe ? 'You' : chats.displayName(quoted.key.sender ?? quoted.key.chat);
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: colors.surface.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(8),
        border: Border(left: BorderSide(color: colors.primary, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(sender, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: colors.primary, fontWeight: FontWeight.w600)),
          Text(formatMessagePreview(quoted.content), maxLines: 2, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: fg.withValues(alpha: 0.85))),
        ],
      ),
    );
  }

  Widget _buildTick(ColorScheme colors) {
    final (icon, color, tip) = switch (item.status) {
      DeliveryStatus.sent => (Icons.check, colors.onSurfaceVariant, 'Sent'),
      DeliveryStatus.delivered => (Icons.done_all, colors.onSurfaceVariant, 'Delivered'),
      DeliveryStatus.read => (Icons.done_all, const Color(0xFF34B7F1), 'Read'),
    };
    return Tooltip(message: tip, child: Icon(icon, size: 15, color: color));
  }

  Widget _buildBody(BuildContext context, Color fg) {
    if (item.deleted) {
      return Text('This message was deleted', style: TextStyle(color: fg.withValues(alpha: 0.75), fontStyle: FontStyle.italic));
    }
    return switch (item.content) {
      TextContent(:final text) => SelectableText(text, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: fg)),
      final ImageContent image => _ImageBody(chats: chats, item: item, content: image, fg: fg),
      DocumentContent(:final fileName, :final title, :final media, :final caption) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.insert_drive_file_outlined, color: fg),
              const SizedBox(width: 8),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(fileName ?? title ?? 'Document', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: fg, fontWeight: FontWeight.w600)),
                    Text(formatBytes(media.size), style: Theme.of(context).textTheme.labelSmall?.copyWith(color: fg.withValues(alpha: 0.75))),
                  ],
                ),
              ),
            ],
          ),
          if (caption?.isNotEmpty == true) Padding(padding: const EdgeInsets.only(top: 6), child: SelectableText(caption!, style: TextStyle(color: fg))),
        ],
      ),
      final other => Text(formatMessagePreview(other), style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: fg)),
    };
  }
}

class _ImageBody extends StatefulWidget {
  const _ImageBody({required this.chats, required this.item, required this.content, required this.fg});
  final ChatState chats;
  final MessageItem item;
  final ImageContent content;
  final Color fg;

  @override
  State<_ImageBody> createState() => _ImageBodyState();
}

class _ImageBodyState extends State<_ImageBody> {
  @override
  void initState() {
    super.initState();
    _maybeDownload();
  }

  @override
  void didUpdateWidget(covariant _ImageBody oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.item.key.id != widget.item.key.id) _maybeDownload();
  }

  void _maybeDownload() {
    final id = widget.item.key.id;
    if (widget.chats.mediaBytesFor(id) != null || widget.chats.isDownloadingMedia(id) || widget.chats.mediaErrorFor(id) != null || !widget.chats.isConnected) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(widget.chats.downloadImage(widget.item));
    });
  }

  @override
  Widget build(BuildContext context) {
    final id = widget.item.key.id;
    final bytes = widget.chats.mediaBytesFor(id);
    final loading = widget.chats.isDownloadingMedia(id);
    final error = widget.chats.mediaErrorFor(id);
    final thumb = widget.content.media.thumbnail;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: bytes != null
              ? ConstrainedBox(constraints: const BoxConstraints(maxWidth: 260, maxHeight: 300), child: Image.memory(bytes, fit: BoxFit.cover))
              : SizedBox(
                  width: 220,
                  height: 150,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (thumb != null && thumb.isNotEmpty) Image.memory(thumb, fit: BoxFit.cover, gaplessPlayback: true),
                      ColoredBox(
                        color: Colors.black38,
                        child: Center(
                          child: loading
                              ? const CircularProgressIndicator(color: Colors.white)
                              : FilledButton.tonal(onPressed: () => widget.chats.downloadImage(widget.item), child: Text(error == null ? 'Load photo' : 'Retry')),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
        if (error != null && bytes == null)
          Padding(padding: const EdgeInsets.only(top: 4), child: Text(error, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Theme.of(context).colorScheme.error))),
        if (widget.content.caption?.isNotEmpty == true)
          Padding(padding: const EdgeInsets.only(top: 6), child: SelectableText(widget.content.caption!, style: TextStyle(color: widget.fg))),
      ],
    );
  }
}
