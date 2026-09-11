import 'package:flutter/material.dart';
import 'package:riff/core/theme/riff_theme.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RiffTheme.background,
      appBar: AppBar(
        backgroundColor: RiffTheme.background,
        elevation: 0,
        title: const Text(
          'EXPLORE PULSE',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, letterSpacing: 0.5),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        children: [
          // Search Input Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: RiffTheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: RiffTheme.surfaceBorder, width: 1),
            ),
            child: const TextField(
              style: TextStyle(color: Colors.white, fontSize: 14),
              decoration: InputDecoration(
                icon: Icon(Icons.search, color: RiffTheme.textMuted),
                hintText: 'Search hot takes, sounds, or creators...',
                hintStyle: TextStyle(color: RiffTheme.textMuted),
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Trending Topics
          const Text(
            'TRENDING DISCOURSE',
            style: TextStyle(
              color: RiffTheme.neonYellow,
              fontWeight: FontWeight.w900,
              fontSize: 12,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _TagChip(label: '#techtheater', count: '48.2k Riffs', color: RiffTheme.neonYellow),
              _TagChip(label: '#nightdumps', count: '32.1k Riffs', color: RiffTheme.cyberCyan),
              _TagChip(label: '#campusconfessions', count: '29.4k Riffs', color: RiffTheme.neonMint),
              _TagChip(label: '#hotTakesOnly', count: '18.9k Riffs', color: RiffTheme.electricPink),
              _TagChip(label: '#filmtok', count: '14.5k Riffs', color: RiffTheme.flameOrange),
            ],
          ),
          const SizedBox(height: 28),

          // Viral Sounds
          const Text(
            'VIRAL AUDIO TRACKS',
            style: TextStyle(
              color: RiffTheme.cyberCyan,
              fontWeight: FontWeight.w900,
              fontSize: 12,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 12),
          _SoundTile(
            title: 'Chopin - Nocturne in E Minor (Lofi)',
            artist: 'SoundLab • 14.2k Riffs',
            duration: '0:15',
          ),
          _SoundTile(
            title: 'Synthwave Tokyo Drive',
            artist: 'Retrowave 80s • 9.8k Riffs',
            duration: '0:22',
          ),
          _SoundTile(
            title: 'Corporate Meeting Sarcasm',
            artist: '@alexm • 6.4k Riffs',
            duration: '0:08',
          ),
        ],
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final String label;
  final String count;
  final Color color;

  const _TagChip({
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: RiffTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: RiffTheme.surfaceBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13)),
          Text(count, style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 10.5)),
        ],
      ),
    );
  }
}

class _SoundTile extends StatelessWidget {
  final String title;
  final String artist;
  final String duration;

  const _SoundTile({
    required this.title,
    required this.artist,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: RiffTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: RiffTheme.surfaceBorder, width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: RiffTheme.cyberCyan.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.music_note_rounded, color: RiffTheme.cyberCyan),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  artist,
                  style: const TextStyle(color: RiffTheme.textMuted, fontSize: 11),
                ),
              ],
            ),
          ),
          Text(
            duration,
            style: const TextStyle(color: RiffTheme.textMuted, fontSize: 11, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
