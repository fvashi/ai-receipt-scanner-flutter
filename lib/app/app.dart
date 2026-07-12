import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../core/widgets/offline_banner.dart';
import 'auth_state_notifier.dart';
import 'injection.dart';
import 'router.dart';

class ReceiptAIApp extends StatefulWidget {
  const ReceiptAIApp({super.key});

  @override
  State<ReceiptAIApp> createState() => _ReceiptAIAppState();
}

class _ReceiptAIAppState extends State<ReceiptAIApp> {
  late final _router = createRouter(getIt<AuthStateNotifier>());

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'ReceiptAI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: _router,
      builder: (context, child) => OfflineBanner(child: child ?? const SizedBox.shrink()),
    );
  }
}
