import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riff/core/theme/riff_theme.dart';
import 'package:riff/shared/models/riff_model.dart';
import 'package:riff/shared/services/riff_service.dart';
import 'package:riff/features/feed/presentation/widgets/riff_post_card.dart';
import 'package:riff/features/feed/presentation/widgets/thread_drawer.dart';

class RiffFeedScreen extends ConsumerStatefulWidget {
  const RiffFeedScreen({super.key});

  @override
  ConsumerState<RiffFeedScreen> createState() => _RiffFeedScreenState();
}

class _RiffFeedScreenState extends ConsumerState<RiffFeedScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _openThread(RiffModel riff) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ThreadDrawer(riff: riff),
    );
  }

  void _onRiffRemix(RiffModel riff) {
    context.push('/compose', extra: riff);
  }

  @override
  Widget build(BuildContext context) {
    final riffs = ref.watch(riffServiceProvider);

    return Scaffold(
      backgroundColor: RiffTheme.background,
      appBar: AppBar(
        backgroundColor: RiffTheme.background,
        elevation: 0,
        centerTitle: false,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: RiffTheme.neonYellow,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                'RIFF',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                  letterSpacing: -0.5,
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded, color: Colors.white, size: 24),
            onPressed: () => context.go('/explore'),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(44),
          child: Container(
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: RiffTheme.surfaceBorder, width: 0.8)),
            ),
            child: TabBar(
              controller: _tabController,
              indicatorColor: RiffTheme.neonYellow,
              indicatorWeight: 2.5,
              labelColor: Colors.white,
              unselectedLabelColor: RiffTheme.textMuted,
              labelStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5),
              tabs: const [
                Tab(text: 'For You'),
                Tab(text: 'Following'),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/compose'),
        backgroundColor: RiffTheme.neonYellow,
        child: const Icon(Icons.edit_outlined, color: Colors.black),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // ── For You Timeline ──────────────────────────────────
          _buildTimeline(riffs),

          // ── Following Timeline ────────────────────────────────
          _buildTimeline(riffs.where((r) => !r.isMasked).toList()),
        ],
      ),
    );
  }

  Widget _buildTimeline(List<RiffModel> list) {
    if (list.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: const BoxDecoration(
                  color: RiffTheme.surface,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.forum_outlined, size: 32, color: RiffTheme.textMuted),
              ),
              const SizedBox(height: 16),
              const Text(
                'Your timeline is quiet',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Be the first to drop a hot take, photo dump, or video clip.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: RiffTheme.textMuted,
                  fontSize: 13.5,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () => context.push('/compose'),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Drop a Riff'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: RiffTheme.neonYellow,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  textStyle: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (context, index) {
        final riff = list[index];
        return RiffPostCard(
          riff: riff,
          onLike: () => ref.read(riffServiceProvider.notifier).toggleLike(riff.id),
          onComment: () => _openThread(riff),
          onRiffRemix: () => _onRiffRemix(riff),
          onShare: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                backgroundColor: RiffTheme.surfaceElevated,
                content: Text(
                  'Link copied to clipboard!',
                  style: TextStyle(color: RiffTheme.neonYellow, fontWeight: FontWeight.bold),
                ),
                duration: Duration(seconds: 1),
              ),
            );
          },
        );
      },
    );
  }
}
