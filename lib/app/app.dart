import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'router.dart';
import 'theme/wisp_theme.dart';

class WispCarApp extends StatelessWidget {
  const WispCarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp.router(
        title: 'Wisp Car',
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.dark,
        theme: WispTheme.light(),
        darkTheme: WispTheme.dark(),
        routerConfig: appRouter,
      ),
    );
  }
}
