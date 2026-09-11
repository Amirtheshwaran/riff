import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riff/core/theme/riff_theme.dart';
import 'package:riff/core/navigation/router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: RiffApp()));
}

class RiffApp extends ConsumerWidget {
  const RiffApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Riff | Mixed-Media Social',
      debugShowCheckedModeBanner: false,
      theme: RiffTheme.darkTheme,
      routerConfig: router,
    );
  }
}
