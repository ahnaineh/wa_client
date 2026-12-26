import 'dart:async';

import 'package:flutter/material.dart';

import 'call_bar.dart';
import 'chat_list.dart';
import 'chat_view.dart';
import 'models.dart';
import 'session_state.dart';

const double _wideBreakpoint = 720;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.session});
  final SessionState session;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _pendingNotice;

  @override
  void initState() {
    super.initState();
    widget.session.addListener(_showNotice);
  }

  @override
  void dispose() {
    widget.session.removeListener(_showNotice);
    super.dispose();
  }

  void _showNotice() {
    final notice = widget.session.notice;
    if (notice == null || notice == _pendingNotice || !mounted) return;
    _pendingNotice = notice;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(notice)));
      widget.session.clearNotice();
      _pendingNotice = null;
    });
  }

  Future<void> _showNewChatDialog() async {
    final controller = TextEditingController();
    String? error;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          void submit() {
            final problem = widget.session.chats.openChatByInput(controller.text);
            problem != null ? setDialogState(() => error = problem) : Navigator.pop(dialogContext);
          }

          return AlertDialog(
            title: const Text('New chat'),
            content: TextField(
              controller: controller,
              autofocus: true,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(labelText: 'Phone number or WhatsApp ID', hintText: '+1 555 000 1234', errorText: error, border: const OutlineInputBorder()),
              onSubmitted: (_) => submit(),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel')),
              FilledButton(onPressed: submit, child: const Text('Open')),
            ],
          );
        },
      ),
    );
    controller.dispose();
  }

  Future<void> _confirmLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Log out?'),
        content: const Text('This unlinks this device from WhatsApp. You will need to link again.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('Log out')),
        ],
      ),
    );
    if (confirmed == true) await widget.session.logout();
  }

  Widget _buildBanner(BuildContext context, StatusBanner banner) {
    final colors = Theme.of(context).colorScheme;
    final (bg, fg, icon) = switch (banner.tone) {
      BannerTone.error => (colors.errorContainer, colors.onErrorContainer, Icons.error_outline),
      BannerTone.warning => (colors.tertiaryContainer, colors.onTertiaryContainer, Icons.wifi_off_rounded),
      BannerTone.info => (colors.secondaryContainer, colors.onSecondaryContainer, Icons.sync),
    };
    return Material(
      color: bg,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Icon(icon, size: 18, color: fg),
            const SizedBox(width: 10),
            Expanded(child: Text(banner.message, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: fg))),
            if (banner.actionLabel != null && banner.action != null)
              TextButton(
                onPressed: () => switch (banner.action!) {
                  BannerAction.reconnect => unawaited(widget.session.reconnect()),
                  BannerAction.relink => unawaited(widget.session.retryLinking()),
                },
                child: Text(banner.actionLabel!),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final session = widget.session;
    final chats = session.chats;
    final calls = session.calls;
    final colors = Theme.of(context).colorScheme;
    final account = session.me?.name.trim().isNotEmpty == true
        ? session.me!.name
        : session.me != null
        ? formatJid(session.me!.id)
        : 'WhatsApp';

    return ListenableBuilder(
      listenable: chats,
      builder: (context, _) => LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= _wideBreakpoint;
          final selected = chats.selectedChat;
          final narrowChat = !isWide && selected != null;

          return PopScope(
            canPop: !narrowChat,
            onPopInvokedWithResult: (didPop, _) {
              if (!didPop && narrowChat) chats.selectChat(null);
            },
            child: Scaffold(
              appBar: narrowChat
                  ? null
                  : AppBar(
                      title: Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(shape: BoxShape.circle, color: session.isConnected ? const Color(0xFF00A884) : colors.outline),
                          ),
                          const SizedBox(width: 10),
                          Flexible(child: Text(account, overflow: TextOverflow.ellipsis)),
                        ],
                      ),
                      actions: [
                        IconButton(tooltip: 'New chat', onPressed: _showNewChatDialog, icon: const Icon(Icons.add_comment_outlined)),
                        IconButton(tooltip: 'Log out', onPressed: _confirmLogout, icon: const Icon(Icons.logout_rounded)),
                      ],
                    ),
              body: SafeArea(
                top: narrowChat,
                bottom: false,
                child: Column(
                  children: [
                    if (session.banner != null) _buildBanner(context, session.banner!),
                    CallBar(calls: calls, displayName: chats.displayName),
                    Expanded(
                      child: isWide
                          ? Row(
                              children: [
                                SizedBox(width: 320, child: ChatList(chats: chats, onNewChat: _showNewChatDialog)),
                                const VerticalDivider(width: 1),
                                Expanded(
                                  child: selected == null
                                      ? Center(child: Text('Select a chat to start messaging', style: Theme.of(context).textTheme.titleMedium))
                                      : ChatView(chats: chats, calls: calls, chat: selected),
                                ),
                              ],
                            )
                          : selected == null
                          ? ChatList(chats: chats, onNewChat: _showNewChatDialog)
                          : ChatView(chats: chats, calls: calls, chat: selected, showBackButton: true, onBack: () => chats.selectChat(null)),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
