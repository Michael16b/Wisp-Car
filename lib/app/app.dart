import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'router.dart';
import 'theme/theme_provider.dart';
import 'theme/wisp_theme.dart';

class WispCarApp extends StatelessWidget {
  const WispCarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(child: const _WispCarThemeConsumer());
  }
}

class _WispCarThemeConsumer extends ConsumerWidget {
  const _WispCarThemeConsumer();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    return MaterialApp.router(
      title: 'Wisp Car',
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: WispTheme.light(),
      darkTheme: WispTheme.dark(),
      routerConfig: appRouter,
    );
  }
}
