import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riff/core/theme/riff_theme.dart';
import 'package:riff/shared/models/riff_model.dart';
import 'package:riff/shared/models/comment_model.dart';
import 'package:riff/shared/services/riff_service.dart';
import 'package:timeago/timeago.dart' as timeago;

class ThreadDrawer extends ConsumerStatefulWidget {
  final RiffModel riff;
  const ThreadDrawer({super.key, required this.riff});

  @override
  ConsumerState<ThreadDrawer> createState() => _ThreadDrawerState();
}

class _ThreadDrawerState extends ConsumerState<ThreadDrawer> {
  final TextEditingController _commentController = TextEditingController();
  bool _isMasked = false;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _submitComment() {
    final text = _commentController.text.trim();
    if (text.isEmpty) return;

    ref.read(commentsProvider.notifier).addComment(
          riffId: widget.riff.id,
          authorName: _isMasked ? 'Phantom Kestrel' : 'Amirthesh',
          authorHandle: _isMasked ? '@phantom_kestrel' : '@amirthesh',
          isMasked: _isMasked,
          maskColorHex: '#00F090',
          text: text,
        );

    ref.read(riffServiceProvider.notifier).incrementComments(widget.riff.id);
    _commentController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final allComments = ref.watch(commentsProvider);
    final comments = allComments[widget.riff.id] ?? const [];

    return Container(
      height: MediaQuery.of(context).size.height * 0.72,
      decoration: const BoxDecoration(
        color: RiffTheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Drag Handle
          const SizedBox(height: 10),
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: RiffTheme.surfaceBorder,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 12),

          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'THREAD DISCOURSE (${comments.length})',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.5,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, size: 20, color: RiffTheme.textMuted),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          const Divider(color: RiffTheme.surfaceBorder, height: 1),

          // Comments List
          Expanded(
            child: comments.isEmpty
                ? const Center(
                    child: Text(
                      'No takes yet. Be the first to riff.',
                      style: TextStyle(color: RiffTheme.textMuted, fontSize: 13),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    itemCount: comments.length,
                    itemBuilder: (context, index) {
                      final c = comments[index];
                      return _CommentItem(comment: c);
                    },
                  ),
          ),

          // Bottom Input Bar with Mask Toggle
          Container(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
            decoration: const BoxDecoration(
              color: RiffTheme.surfaceElevated,
              border: Border(top: BorderSide(color: RiffTheme.surfaceBorder, width: 1)),
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  // Mask / Real Name Toggle Pill
                  GestureDetector(
                    onTap: () => setState(() => _isMasked = !_isMasked),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: _isMasked ? RiffTheme.neonMint : RiffTheme.neonYellow,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        _isMasked ? '🎭' : '👤',
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),

                  // Input Field
                  Expanded(
                    child: TextField(
                      controller: _commentController,
                      style: const TextStyle(color: Colors.white, fontSize: 13.5),
                      decoration: InputDecoration(
                        hintText: _isMasked ? 'Reply as @phantom_kestrel...' : 'Add your take...',
                        hintStyle: const TextStyle(color: RiffTheme.textMuted, fontSize: 13),
                        filled: true,
                        fillColor: RiffTheme.surface,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onSubmitted: (_) => _submitComment(),
                    ),
                  ),
                  const SizedBox(width: 8),

                  // Send Button
                  IconButton(
                    icon: const Icon(Icons.arrow_upward_rounded, color: RiffTheme.neonYellow),
                    onPressed: _submitComment,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CommentItem extends StatelessWidget {
  final CommentModel comment;
  const _CommentItem({required this.comment});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Color(int.parse(comment.maskColorHex.replaceFirst('#', '0xFF'))),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  comment.isMasked ? '🎭' : comment.authorName[0].toUpperCase(),
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black),
                ),
              ),
              const SizedBox(width: 10),

              // Body
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          comment.authorHandle,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          timeago.format(comment.createdAt, locale: 'en_short'),
                          style: const TextStyle(
                            color: RiffTheme.textMuted,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      comment.text,
                      style: const TextStyle(
                        color: RiffTheme.textPrimary,
                        fontSize: 13,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),

              // Like Heart
              Column(
                children: [
                  const Icon(Icons.favorite_border_rounded, size: 16, color: RiffTheme.textMuted),
                  if (comment.likeCount > 0)
                    Text(
                      '${comment.likeCount}',
                      style: const TextStyle(fontSize: 10, color: RiffTheme.textMuted),
                    ),
                ],
              ),
            ],
          ),

          // Nested Replies if any
          if (comment.replies.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.only(left: 42, top: 10),
              child: Column(
                children: comment.replies.map((reply) => _CommentItem(comment: reply)).toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
