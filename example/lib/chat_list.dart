import 'package:flutter/material.dart';

import 'chat_state.dart';
import 'models.dart';

class ChatList extends StatelessWidget {
  const ChatList({super.key, required this.chats, required this.onNewChat});

  final ChatState chats;
  final VoidCallback onNewChat;

  @override
  Widget build(BuildContext context) {
    final items = chats.chats;
    final colors = Theme.of(context).colorScheme;

    if (items.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.forum_outlined, size: 46, color: colors.onSurfaceVariant),
              const SizedBox(height: 10),
              Text('No chats yet', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(
                'Recent chats from your phone appear here, or start one by phone number.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 14),
              FilledButton.tonalIcon(
                onPressed: onNewChat,
                icon: const Icon(Icons.add_comment_outlined),
                label: const Text('New chat'),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, _) => const Divider(height: 1, indent: 72),
      itemBuilder: (context, index) {
        final chat = items[index];
        final name = chats.displayName(chat.id);
        final last = chat.lastMessage;
        final time = chat.lastActivity ?? last?.timestamp;
        final preview = last == null
            ? 'No messages yet'
            : last.deleted
            ? 'This message was deleted'
            : '${last.fromMe ? 'You: ' : ''}${formatMessagePreview(last.content)}';

        return ListTile(
          selected: chat.id == chats.selectedChatId,
          selectedTileColor: colors.secondaryContainer.withValues(alpha: 0.55),
          onTap: () => chats.selectChat(chat.id),
          leading: CircleAvatar(
            backgroundColor: colors.primaryContainer,
            foregroundColor: colors.onPrimaryContainer,
            child: chat.isGroup ? const Icon(Icons.group_outlined) : Text(_initial(name)),
          ),
          title: Row(
            children: [
              Expanded(
                child: Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: chat.unreadCount > 0 ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
              if (time != null) ...[
                const SizedBox(width: 8),
                Text(
                  formatTime(time),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: chat.unreadCount > 0 ? colors.primary : colors.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
          subtitle: Row(
            children: [
              Expanded(
                child: Text(
                  preview,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                    fontStyle: last?.deleted == true ? FontStyle.italic : FontStyle.normal,
                  ),
                ),
              ),
              if (chat.unreadCount > 0) ...[
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(12)),
                  child: Text(
                    '${chat.unreadCount}',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: colors.onPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  String _initial(String value) {
    final cleaned = value.replaceAll(RegExp(r'[^A-Za-z0-9]'), '');
    return cleaned.isEmpty ? '?' : cleaned[0].toUpperCase();
  }
}
