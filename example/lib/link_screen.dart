import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import 'models.dart';
import 'session_state.dart';

enum _LinkMethod { qrCode, phoneNumber }

class LinkScreen extends StatefulWidget {
  const LinkScreen({super.key, required this.session});
  final SessionState session;

  @override
  State<LinkScreen> createState() => _LinkScreenState();
}

class _LinkScreenState extends State<LinkScreen> {
  final _phoneController = TextEditingController();
  _LinkMethod _method = _LinkMethod.qrCode;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = widget.session;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('WhatsApp Example')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (session.banner != null) ...[
                  _StatusCard(banner: session.banner!, session: session),
                  const SizedBox(height: 16),
                ],
                Card(
                  elevation: 0,
                  color: colors.surfaceContainerLow,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: BorderSide(color: colors.outlineVariant)),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Icon(Icons.chat_rounded, size: 38, color: colors.primary),
                        const SizedBox(height: 10),
                        Text('Link this device', style: text.headlineSmall, textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        SegmentedButton<_LinkMethod>(
                          segments: const [
                            ButtonSegment(value: _LinkMethod.qrCode, label: Text('QR code'), icon: Icon(Icons.qr_code_2)),
                            ButtonSegment(value: _LinkMethod.phoneNumber, label: Text('Phone number'), icon: Icon(Icons.dialpad)),
                          ],
                          selected: {_method},
                          onSelectionChanged: (s) => setState(() => _method = s.first),
                        ),
                        const SizedBox(height: 20),
                        if (session.phase == ConnectionPhase.pairing)
                          const Padding(padding: EdgeInsets.symmetric(vertical: 28), child: Column(children: [CircularProgressIndicator(), SizedBox(height: 14), Text('Device linked. Finishing sign-in…')]))
                        else if (_method == _LinkMethod.qrCode)
                          _buildQr(context, session)
                        else
                          _buildPhone(context, session),
                        if (session.linkingError != null) ...[
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: colors.errorContainer, borderRadius: BorderRadius.circular(12)),
                            child: Row(
                              children: [
                                Expanded(child: Text(session.linkingError!, style: text.bodySmall?.copyWith(color: colors.onErrorContainer))),
                                TextButton(onPressed: session.retryLinking, child: const Text('Try again')),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQr(BuildContext context, SessionState session) {
    final colors = Theme.of(context).colorScheme;
    if (session.phase == ConnectionPhase.loggedOut) {
      return FilledButton.icon(onPressed: session.retryLinking, icon: const Icon(Icons.refresh), label: const Text('Get new QR code'));
    }
    if (session.qrCode == null) {
      return const Padding(padding: EdgeInsets.symmetric(vertical: 28), child: Column(children: [CircularProgressIndicator(), SizedBox(height: 14), Text('Waiting for QR code…')]));
    }
    return Column(
      children: [
        // White backing keeps the QR code scannable in dark mode.
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: colors.outlineVariant)),
          child: QrImageView(data: session.qrCode!, size: 220, backgroundColor: Colors.white),
        ),
        const SizedBox(height: 14),
        Text('Open WhatsApp on your phone, tap Linked devices > Link a device, and scan this code.', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant), textAlign: TextAlign.center),
      ],
    );
  }

  Widget _buildPhone(BuildContext context, SessionState session) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.done,
          decoration: const InputDecoration(labelText: 'Phone number', hintText: '+1 555 000 1234', helperText: 'Include your country code.', border: OutlineInputBorder(), prefixIcon: Icon(Icons.phone_outlined)),
          onSubmitted: (_) => session.requestPairingCode(_phoneController.text),
        ),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: session.requestingPairingCode ? null : () => session.requestPairingCode(_phoneController.text),
          child: session.requestingPairingCode
              ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2))
              : const Text('Get pairing code'),
        ),
        if (session.pairingCode != null) ...[
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
            decoration: BoxDecoration(color: colors.primaryContainer, borderRadius: BorderRadius.circular(14)),
            child: SelectableText(
              formatPairingCode(session.pairingCode!),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: colors.onPrimaryContainer, fontFamily: 'monospace', letterSpacing: 3, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 10),
          Text('On your phone, open WhatsApp > Linked devices > Link a device > Link with phone number instead, and enter this code.', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant), textAlign: TextAlign.center),
        ],
      ],
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.banner, required this.session});
  final StatusBanner banner;
  final SessionState session;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final (bg, fg, icon) = switch (banner.tone) {
      BannerTone.error => (colors.errorContainer, colors.onErrorContainer, Icons.error_outline),
      BannerTone.warning => (colors.tertiaryContainer, colors.onTertiaryContainer, Icons.warning_amber_rounded),
      BannerTone.info => (colors.secondaryContainer, colors.onSecondaryContainer, Icons.info_outline),
    };
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          Icon(icon, color: fg),
          const SizedBox(width: 12),
          Expanded(child: Text(banner.message, style: TextStyle(color: fg))),
          if (banner.actionLabel != null && banner.action != null)
            TextButton(
              onPressed: () => switch (banner.action!) {
                BannerAction.reconnect => session.reconnect(),
                BannerAction.relink => session.retryLinking(),
              },
              child: Text(banner.actionLabel!),
            ),
        ],
      ),
    );
  }
}
