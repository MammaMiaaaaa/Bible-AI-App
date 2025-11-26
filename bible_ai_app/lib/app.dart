import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';

class BibleApp extends ConsumerWidget {
  const BibleApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'Bible AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      routerConfig: router,
      builder: (context, child) => _MessagingNavHandler(child: child ?? const SizedBox.shrink()),
    );
  }
}

class _MessagingNavHandler extends ConsumerStatefulWidget {
  const _MessagingNavHandler({required this.child});

  final Widget child;

  @override
  ConsumerState<_MessagingNavHandler> createState() => _MessagingNavHandlerState();
}

class _MessagingNavHandlerState extends ConsumerState<_MessagingNavHandler> {
  @override
  void initState() {
    super.initState();
    // Opened from background
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      _handleMessageTap(message);
    });
    // Opened from terminated state
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null) {
        // Delay to ensure router is ready
        WidgetsBinding.instance.addPostFrameCallback((_) => _handleMessageTap(message));
      }
    });
  }

  void _handleMessageTap(RemoteMessage message) {
    final router = ref.read(appRouterProvider);
    // We can pass docId via state if needed later; for now, just navigate
    if (mounted) {
      router.go('/devotional');
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
