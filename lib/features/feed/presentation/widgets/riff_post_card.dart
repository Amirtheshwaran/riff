import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:riff/core/theme/riff_theme.dart';
import 'package:riff/shared/models/riff_model.dart';
import 'package:timeago/timeago.dart' as timeago;

class RiffPostCard extends StatelessWidget {
  final RiffModel riff;
  final VoidCallback onLike;
  final VoidCallback onComment;
  final VoidCallback onRiffRemix;
  final VoidCallback onShare;

  const RiffPostCard({
    super.key,
    required this.riff,
    required this.onLike,
    required this.onComment,
    required this.onRiffRemix,
    required this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: RiffTheme.surface,
        border: Border(
          bottom: BorderSide(color: RiffTheme.surfaceBorder, width: 0.8),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Author Avatar ───────────────────────────────────────
          _buildAvatar(),
          const SizedBox(width: 12),

          // ── Main Content Column ─────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header (Name, Handle, Time, Badge)
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        riff.authorName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      riff.authorHandle,
                      style: const TextStyle(
                        color: RiffTheme.textMuted,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '• ${timeago.format(riff.createdAt, locale: 'en_short')}',
                      style: const TextStyle(
                        color: RiffTheme.textMuted,
                        fontSize: 12,
                      ),
                    ),
                    const Spacer(),
                    if (riff.isMasked)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Color(int.parse(riff.maskColorHex.replaceFirst('#', '0xFF'))),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'MASK',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),

                // Post Text
                if (riff.textTake != null && riff.textTake!.isNotEmpty) ...[
                  Text(
                    riff.textTake!,
                    style: const TextStyle(
                      color: RiffTheme.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 10),
                ],

                // Caption (if distinct from text take)
                if (riff.caption.isNotEmpty && riff.type != RiffType.text) ...[
                  Text(
                    riff.caption,
                    style: const TextStyle(
                      color: RiffTheme.textSecondary,
                      fontSize: 14,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 10),
                ],

                // ── Media Attachment (Photo Carousel or Single Image) ──
                if (riff.type == RiffType.photo && riff.photoUrls.isNotEmpty) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      height: 200,
                      color: RiffTheme.surfaceElevated,
                      child: PageView.builder(
                        itemCount: riff.photoUrls.length,
                        itemBuilder: (context, idx) {
                          return CachedNetworkImage(
                            imageUrl: riff.photoUrls[idx],
                            fit: BoxFit.cover,
                            placeholder: (_, __) => const Center(
                              child: CircularProgressIndicator(color: RiffTheme.neonYellow),
                            ),
                            errorWidget: (_, __, ___) => const Icon(Icons.broken_image, color: RiffTheme.textMuted),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],

                // ── Quote / Remix Box ──────────────────────────────
                if (riff.quote != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: RiffTheme.surfaceElevated,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: RiffTheme.surfaceBorder, width: 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.repeat_rounded, size: 14, color: RiffTheme.neonYellow),
                            const SizedBox(width: 4),
                            Text(
                              riff.quote!.authorHandle,
                              style: const TextStyle(
                                color: RiffTheme.neonYellow,
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          riff.quote!.snippet,
                          style: const TextStyle(
                            color: RiffTheme.textSecondary,
                            fontSize: 12.5,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                ],

                // ── Action Row (Replies, Riffs, Likes, Share) ───────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _ActionPill(
                      icon: Icons.chat_bubble_outline_rounded,
                      label: '${riff.commentCount}',
                      onTap: onComment,
                    ),
                    _ActionPill(
                      icon: Icons.repeat_rounded,
                      label: '${riff.quoteCount}',
                      activeColor: RiffTheme.neonYellow,
                      onTap: onRiffRemix,
                    ),
                    _ActionPill(
                      icon: riff.isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                      label: '${riff.likeCount}',
                      isActive: riff.isLiked,
                      activeColor: RiffTheme.electricPink,
                      onTap: onLike,
                    ),
                    _ActionPill(
                      icon: Icons.share_outlined,
                      label: '',
                      onTap: onShare,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    final avatarColor = Color(int.parse(riff.maskColorHex.replaceFirst('#', '0xFF')));

    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: avatarColor,
        shape: BoxShape.circle,
      ),
      child: ClipOval(
        child: riff.authorAvatarUrl != null
            ? CachedNetworkImage(
                imageUrl: riff.authorAvatarUrl!,
                fit: BoxFit.cover,
              )
            : Center(
                child: Text(
                  riff.isMasked ? '🎭' : riff.authorName[0].toUpperCase(),
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
              ),
      ),
    );
  }
}

class _ActionPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final Color activeColor;
  final VoidCallback onTap;

  const _ActionPill({
    required this.icon,
    required this.label,
    this.isActive = false,
    this.activeColor = Colors.white,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 18,
            color: isActive ? activeColor : RiffTheme.textMuted,
          ),
          if (label.isNotEmpty) ...[
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                color: isActive ? activeColor : RiffTheme.textMuted,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
