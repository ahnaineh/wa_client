import 'package:flutter/material.dart';
import 'package:wa_client/wa_client.dart';

import 'call_controller.dart';
import 'models.dart';

class CallBar extends StatelessWidget {
  const CallBar({super.key, required this.calls, required this.displayName});

  final CallController calls;
  final String Function(String id) displayName;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: calls,
      builder: (context, _) {
        if (calls.active != null) return _buildActive(context, calls.active!);
        if (calls.incoming != null) return _buildIncoming(context, calls.incoming!);
        if (calls.lastEndedMessage != null) return _buildEnded(context, calls.lastEndedMessage!);
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildIncoming(BuildContext context, CallChange call) {
    final colors = Theme.of(context).colorScheme;
    final caller = displayName(call.group ?? call.from);
    return Material(
      color: colors.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Wrap(
          spacing: 12,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: WrapAlignment.spaceBetween,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.ring_volume_rounded, color: colors.onSecondaryContainer),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(caller, style: Theme.of(context).textTheme.titleSmall?.copyWith(color: colors.onSecondaryContainer)),
                    Text(
                      call.video ? 'Incoming video call (voice only)' : 'Incoming voice call',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSecondaryContainer),
                    ),
                  ],
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                FilledButton.icon(
                  onPressed: calls.isBusy ? null : calls.answerIncoming,
                  style: FilledButton.styleFrom(backgroundColor: const Color(0xFF1B8A5A), foregroundColor: Colors.white),
                  icon: const Icon(Icons.call),
                  label: const Text('Answer'),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: calls.isBusy ? null : calls.declineIncoming,
                  style: FilledButton.styleFrom(backgroundColor: colors.error, foregroundColor: colors.onError),
                  icon: const Icon(Icons.call_end),
                  label: const Text('Decline'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActive(BuildContext context, ActiveCall call) {
    final colors = Theme.of(context).colorScheme;
    final status = [
      switch (call.phase) {
        ActiveCallPhase.ringingOut => 'Ringing…',
        ActiveCallPhase.connecting => 'Connecting…',
        ActiveCallPhase.connected =>
          call.connectedAt == null ? 'Connected' : formatDuration(DateTime.now().difference(call.connectedAt!)),
      },
      if (call.isMuted) 'Muted',
      if (call.peerMuted) 'Other muted',
    ].join(' · ');

    return Material(
      color: colors.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              alignment: WrapAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.phone_in_talk_rounded, color: colors.onPrimaryContainer),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(displayName(call.peerId), style: Theme.of(context).textTheme.titleSmall?.copyWith(color: colors.onPrimaryContainer)),
                        Text(status, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onPrimaryContainer)),
                      ],
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FilledButton.tonalIcon(
                      onPressed: calls.isMuting ? null : calls.toggleMute,
                      icon: Icon(call.isMuted ? Icons.mic_off : Icons.mic),
                      label: Text(call.isMuted ? 'Unmute' : 'Mute'),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.icon(
                      onPressed: calls.isHangingUp ? null : calls.hangUp,
                      style: FilledButton.styleFrom(backgroundColor: colors.error, foregroundColor: colors.onError),
                      icon: const Icon(Icons.call_end),
                      label: const Text('Hang up'),
                    ),
                  ],
                ),
              ],
            ),
            if (call.troubleMessage != null)
              Container(
                margin: const EdgeInsets.only(top: 8),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: colors.tertiaryContainer, borderRadius: BorderRadius.circular(8)),
                child: Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, size: 16, color: colors.onTertiaryContainer),
                    const SizedBox(width: 8),
                    Expanded(child: Text(call.troubleMessage!, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onTertiaryContainer))),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildEnded(BuildContext context, String message) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Row(
          children: [
            Icon(Icons.call_end, size: 18, color: colors.onSurfaceVariant),
            const SizedBox(width: 10),
            Expanded(child: Text(message, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant))),
            IconButton(tooltip: 'Dismiss', visualDensity: VisualDensity.compact, onPressed: calls.dismissLastEnded, icon: const Icon(Icons.close, size: 18)),
          ],
        ),
      ),
    );
  }
}
