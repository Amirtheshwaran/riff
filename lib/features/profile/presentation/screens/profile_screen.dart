import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riff/core/theme/riff_theme.dart';
import 'package:riff/shared/models/riff_model.dart';
import 'package:riff/shared/services/riff_service.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> with SingleTickerProviderStateMixin {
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

  @override
  Widget build(BuildContext context) {
    final riffs = ref.watch(riffServiceProvider);
    final publicRiffs = riffs.where((r) => !r.isMasked).toList();
    final maskedRiffs = riffs.where((r) => r.isMasked).toList();

    return Scaffold(
      backgroundColor: RiffTheme.background,
      appBar: AppBar(
        backgroundColor: RiffTheme.background,
        elevation: 0,
        title: const Text(
          '@amirthesh',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu_rounded, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: NestedScrollView(
        headerSliverBuilder: (context, _) => [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Avatar
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: RiffTheme.neonYellow, width: 2.5),
                    ),
                    child: ClipOval(
                      child: CachedNetworkImage(
                        imageUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  const Text(
                    'Amirthesh',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Building next-gen social platforms • Tech & Night drives',
                    style: TextStyle(color: RiffTheme.textSecondary, fontSize: 12.5),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),

                  // Stats Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _StatColumn(label: 'Following', count: '412'),
                      _VerticalDivider(),
                      _StatColumn(label: 'Followers', count: '1.8K'),
                      _VerticalDivider(),
                      _StatColumn(label: 'Likes', count: '14.2K'),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Edit Profile Button
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: RiffTheme.surfaceBorder, width: 1.5),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      minimumSize: const Size.fromHeight(40),
                    ),
                    child: const Text('Edit Profile', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _SliverTabBarDelegate(
              TabBar(
                controller: _tabController,
                indicatorColor: RiffTheme.neonYellow,
                indicatorWeight: 3,
                labelColor: Colors.white,
                unselectedLabelColor: RiffTheme.textMuted,
                tabs: const [
                  Tab(icon: Icon(Icons.grid_on_rounded), text: 'PUBLIC GRID'),
                  Tab(icon: Icon(Icons.masks_rounded), text: 'MASK VAULT'),
                ],
              ),
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            // Public Grid
            _RiffGrid(riffs: publicRiffs),

            // Mask Vault (Private to author)
            _RiffGrid(riffs: maskedRiffs),
          ],
        ),
      ),
    );
  }
}

class _RiffGrid extends StatelessWidget {
  final List<RiffModel> riffs;
  const _RiffGrid({required this.riffs});

  @override
  Widget build(BuildContext context) {
    if (riffs.isEmpty) {
      return const Center(
        child: Text(
          'No Riffs yet in this category.',
          style: TextStyle(color: RiffTheme.textMuted, fontSize: 13),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(4),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 3,
        mainAxisSpacing: 3,
        childAspectRatio: 0.75,
      ),
      itemCount: riffs.length,
      itemBuilder: (context, index) {
        final riff = riffs[index];
        return Container(
          decoration: BoxDecoration(
            color: RiffTheme.surface,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (riff.type == RiffType.photo && riff.photoUrls.isNotEmpty)
                CachedNetworkImage(imageUrl: riff.photoUrls.first, fit: BoxFit.cover)
              else if (riff.type == RiffType.text)
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: RiffTheme.textTakeGradients[riff.textGradientIndex % RiffTheme.textTakeGradients.length],
                  ),
                  child: Text(
                    riff.textTake ?? '',
                    style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                )
              else
                Container(
                  color: RiffTheme.surfaceElevated,
                  child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 28),
                ),

              // Format Badge Icon Top Right
              Positioned(
                top: 4,
                right: 4,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.7),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    riff.type == RiffType.video
                        ? Icons.videocam
                        : (riff.type == RiffType.photo ? Icons.photo_library : Icons.text_fields),
                    size: 12,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatColumn extends StatelessWidget {
  final String label;
  final String count;
  const _StatColumn({required this.label, required this.count});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Column(
        children: [
          Text(count, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: RiffTheme.textMuted, fontSize: 11)),
        ],
      ),
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 24, color: RiffTheme.surfaceBorder);
  }
}

class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  _SliverTabBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;
  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: RiffTheme.background,
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverTabBarDelegate oldDelegate) => false;
}
