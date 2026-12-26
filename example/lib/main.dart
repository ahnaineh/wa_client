import 'dart:async';

import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'link_screen.dart';
import 'session_state.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const WhatsAppExampleApp());
}

class WhatsAppExampleApp extends StatefulWidget {
  const WhatsAppExampleApp({super.key, this.session, this.autoStart = true});

  final SessionState? session;
  final bool autoStart;

  @override
  State<WhatsAppExampleApp> createState() => _WhatsAppExampleAppState();
}

class _WhatsAppExampleAppState extends State<WhatsAppExampleApp> {
  late final SessionState _session;
  late final bool _ownsSession;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _ownsSession = widget.session == null;
    _session = widget.session ?? SessionState();
    // Only phones report a pause.
    _lifecycle = AppLifecycleListener(onPause: () => unawaited(_session.pause()), onRestart: _session.resume);
    if (widget.autoStart) unawaited(_session.start());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    if (_ownsSession) _session.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF00A884);
    return MaterialApp(
      title: 'WhatsApp Example',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: seed)),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark),
      ),
      home: ListenableBuilder(
        listenable: _session,
        builder: (context, _) =>
            _session.isLinked ? HomeScreen(session: _session) : LinkScreen(session: _session),
      ),
    );
  }
}
