import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riff/core/navigation/riff_shell.dart';
import 'package:riff/features/feed/presentation/screens/riff_feed_screen.dart';
import 'package:riff/features/explore/presentation/screens/explore_screen.dart';
import 'package:riff/features/compose/presentation/screens/compose_riff_screen.dart';
import 'package:riff/features/inbox/presentation/screens/inbox_screen.dart';
import 'package:riff/features/profile/presentation/screens/profile_screen.dart';
import 'package:riff/shared/models/riff_model.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) => RiffShell(child: child),
        routes: [
          GoRoute(path: '/', builder: (_, __) => const RiffFeedScreen()),
          GoRoute(path: '/explore', builder: (_, __) => const ExploreScreen()),
          GoRoute(path: '/inbox', builder: (_, __) => const InboxScreen()),
          GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
        ],
      ),
      GoRoute(
        path: '/compose',
        builder: (_, state) {
          final quoteRiff = state.extra as RiffModel?;
          return ComposeRiffScreen(quoteRiff: quoteRiff);
        },
      ),
    ],
  );
});
