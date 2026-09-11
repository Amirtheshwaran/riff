import 'package:flutter/material.dart';
import 'package:riff/core/theme/riff_theme.dart';

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RiffTheme.background,
      appBar: AppBar(
        backgroundColor: RiffTheme.background,
        elevation: 0,
        title: const Text(
          'ACTIVITY & NOTIFICATIONS',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 0.5),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          _ActivityTile(
            avatarUrl: 'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=150',
            handle: '@mayaphotos',
            actionText: 'riffed on your hot take: "Async culture > meeting culture"',
            time: '12m ago',
            isRemix: true,
          ),
          _ActivityTile(
            avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
            handle: '@neondrive',
            actionText: 'liked your Tokyo night drive clip',
            time: '1h ago',
            isRemix: false,
          ),
          _ActivityTile(
            avatarUrl: null,
            handle: '@shadow_falcon',
            actionText: 'quoted your take anonymously with a video',
            time: '2h ago',
            isRemix: true,
          ),
        ],
      ),
    );
  }
}

class _ActivityTile extends StatelessWidget {
  final String? avatarUrl;
  final String handle;
  final String actionText;
  final String time;
  final bool isRemix;

  const _ActivityTile({
    required this.avatarUrl,
    required this.handle,
    required this.actionText,
    required this.time,
    required this.isRemix,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: RiffTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isRemix ? RiffTheme.neonYellow.withValues(alpha: 0.4) : RiffTheme.surfaceBorder,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: const BoxDecoration(
              color: RiffTheme.surfaceElevated,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                avatarUrl == null ? '🎭' : '👤',
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(color: Colors.white, fontSize: 13, height: 1.3),
                    children: [
                      TextSpan(
                        text: '$handle ',
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                      TextSpan(
                        text: actionText,
                        style: const TextStyle(color: RiffTheme.textSecondary),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text(time, style: const TextStyle(color: RiffTheme.textMuted, fontSize: 11)),
              ],
            ),
          ),
          if (isRemix)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: RiffTheme.neonYellow,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                'REMIX',
                style: TextStyle(color: Colors.black, fontWeight: FontWeight.w900, fontSize: 9.5),
              ),
            ),
        ],
      ),
    );
  }
}
