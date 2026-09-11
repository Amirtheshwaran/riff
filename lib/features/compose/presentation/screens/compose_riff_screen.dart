import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riff/core/theme/riff_theme.dart';
import 'package:riff/shared/models/riff_model.dart';
import 'package:riff/shared/services/riff_service.dart';
import 'package:google_fonts/google_fonts.dart';

class ComposeRiffScreen extends ConsumerStatefulWidget {
  final RiffModel? quoteRiff;
  const ComposeRiffScreen({super.key, this.quoteRiff});

  @override
  ConsumerState<ComposeRiffScreen> createState() => _ComposeRiffScreenState();
}

class _ComposeRiffScreenState extends ConsumerState<ComposeRiffScreen> {
  RiffType _selectedType = RiffType.text;
  bool _isMasked = false;
  int _selectedGradient = 0;

  final TextEditingController _textTakeController = TextEditingController();
  final TextEditingController _captionController = TextEditingController();
  final List<String> _selectedPhotos = [];

  @override
  void initState() {
    super.initState();
    if (widget.quoteRiff != null) {
      _captionController.text = 'Riffing on ${widget.quoteRiff!.authorHandle} 🔥';
    }
  }

  @override
  void dispose() {
    _textTakeController.dispose();
    _captionController.dispose();
    super.dispose();
  }

  void _publishRiff() {
    final caption = _captionController.text.trim();
    final textTake = _textTakeController.text.trim();

    if (_selectedType == RiffType.text && textTake.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please write your hot take first!')),
      );
      return;
    }

    final newRiff = RiffModel(
      id: 'riff-${DateTime.now().millisecondsSinceEpoch}',
      authorId: 'u-current',
      authorName: _isMasked ? 'Phantom Kestrel' : 'Amirthesh',
      authorHandle: _isMasked ? '@phantom_kestrel' : '@amirthesh',
      authorAvatarUrl: _isMasked ? null : 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
      isMasked: _isMasked,
      maskColorHex: _isMasked ? '#00F090' : '#FFE600',
      type: _selectedType,
      caption: caption,
      textTake: _selectedType == RiffType.text ? textTake : null,
      textGradientIndex: _selectedGradient,
      videoUrl: _selectedType == RiffType.video
          ? 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4'
          : null,
      photoUrls: _selectedType == RiffType.photo
          ? [
              'https://images.unsplash.com/photo-1514565131-fce0801e5785?w=800',
              'https://images.unsplash.com/photo-1519501025264-65ba15a82390?w=800',
            ]
          : const [],
      soundTitle: 'Original Audio - ${_isMasked ? '@phantom_kestrel' : '@amirthesh'}',
      likeCount: 0,
      commentCount: 0,
      quoteCount: 0,
      createdAt: DateTime.now(),
      quote: widget.quoteRiff != null
          ? RiffQuote(
              id: widget.quoteRiff!.id,
              authorHandle: widget.quoteRiff!.authorHandle,
              isMasked: widget.quoteRiff!.isMasked,
              type: widget.quoteRiff!.type,
              snippet: widget.quoteRiff!.type == RiffType.text
                  ? widget.quoteRiff!.textTake ?? ''
                  : widget.quoteRiff!.caption,
            )
          : null,
    );

    ref.read(riffServiceProvider.notifier).addRiff(newRiff);
    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RiffTheme.background,
      appBar: AppBar(
        backgroundColor: RiffTheme.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.quoteRiff != null ? 'RIFF ON THIS' : 'CREATE RIFF',
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 0.5),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: TextButton(
              onPressed: _publishRiff,
              style: TextButton.styleFrom(
                backgroundColor: RiffTheme.neonYellow,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: const Text(
                'DROP',
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, letterSpacing: 0.5),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Identity Toggle (Handle vs. Mask) ──────────────────
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: RiffTheme.surfaceElevated,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: RiffTheme.surfaceBorder, width: 1),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _IdentityCard(
                      icon: '👤',
                      title: '@amirthesh',
                      subtitle: 'Verified Profile',
                      isActive: !_isMasked,
                      color: RiffTheme.neonYellow,
                      onTap: () => setState(() => _isMasked = false),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: _IdentityCard(
                      icon: '🎭',
                      title: '@phantom_kestrel',
                      subtitle: 'Anonymous Mask',
                      isActive: _isMasked,
                      color: RiffTheme.neonMint,
                      onTap: () => setState(() => _isMasked = true),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ── Quoted Post Preview (if remixing) ──────────────────
            if (widget.quoteRiff != null) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: RiffTheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: RiffTheme.neonYellow.withValues(alpha: 0.5), width: 1),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.repeat_rounded, size: 20, color: RiffTheme.neonYellow),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Quoting ${widget.quoteRiff!.authorHandle}',
                            style: const TextStyle(
                              color: RiffTheme.neonYellow,
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            widget.quoteRiff!.type == RiffType.text
                                ? widget.quoteRiff!.textTake ?? ''
                                : widget.quoteRiff!.caption,
                            style: const TextStyle(color: RiffTheme.textSecondary, fontSize: 12),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],

            // ── Format Selector (Text Take / Photo Dump / Video) ──
            Row(
              children: [
                _FormatTab(
                  icon: Icons.text_fields_rounded,
                  label: 'TEXT TAKE',
                  isActive: _selectedType == RiffType.text,
                  onTap: () => setState(() => _selectedType = RiffType.text),
                ),
                const SizedBox(width: 8),
                _FormatTab(
                  icon: Icons.photo_library_outlined,
                  label: 'PHOTO DUMP',
                  isActive: _selectedType == RiffType.photo,
                  onTap: () => setState(() => _selectedType = RiffType.photo),
                ),
                const SizedBox(width: 8),
                _FormatTab(
                  icon: Icons.videocam_outlined,
                  label: 'VIDEO RIFF',
                  isActive: _selectedType == RiffType.video,
                  onTap: () => setState(() => _selectedType = RiffType.video),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // ── Dynamic Composer Area ──────────────────────────────
            if (_selectedType == RiffType.text) ...[
              // Text Take Card Preview
              Container(
                height: 220,
                decoration: BoxDecoration(
                  gradient: RiffTheme.textTakeGradients[_selectedGradient],
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: RiffTheme.surfaceBorder, width: 1.5),
                ),
                padding: const EdgeInsets.all(20),
                alignment: Alignment.center,
                child: TextField(
                  controller: _textTakeController,
                  maxLines: null,
                  style: GoogleFonts.spaceGrotesk(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    height: 1.3,
                  ),
                  decoration: const InputDecoration(
                    hintText: 'Drop your hot take here...\n(Short, sharp, unfiltered)',
                    hintStyle: TextStyle(color: Colors.white38),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Gradient Picker
              Row(
                children: List.generate(RiffTheme.textTakeGradients.length, (i) {
                  return GestureDetector(
                    onTap: () => setState(() => _selectedGradient = i),
                    child: Container(
                      width: 32,
                      height: 32,
                      margin: const EdgeInsets.only(right: 10),
                      decoration: BoxDecoration(
                        gradient: RiffTheme.textTakeGradients[i],
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _selectedGradient == i ? RiffTheme.neonYellow : Colors.transparent,
                          width: 2.5,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ] else if (_selectedType == RiffType.photo) ...[
              Container(
                height: 200,
                decoration: BoxDecoration(
                  color: RiffTheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: RiffTheme.surfaceBorder, width: 1),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.add_photo_alternate_outlined, size: 48, color: RiffTheme.cyberCyan),
                    const SizedBox(height: 8),
                    const Text(
                      'Attach up to 5 photos for carousel',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_selectedPhotos.length} / 5 selected',
                      style: const TextStyle(color: RiffTheme.textMuted, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ] else ...[
              Container(
                height: 200,
                decoration: BoxDecoration(
                  color: RiffTheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: RiffTheme.surfaceBorder, width: 1),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.video_library_outlined, size: 48, color: RiffTheme.electricPink),
                    SizedBox(height: 8),
                    Text(
                      'Select vertical video clip (3–15s)',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                    SizedBox(height: 4),
                    Text('Auto-loops in the global feed', style: TextStyle(color: RiffTheme.textMuted, fontSize: 12)),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 20),

            // ── Caption & Hashtags ────────────────────────────────
            TextField(
              controller: _captionController,
              style: const TextStyle(color: Colors.white, fontSize: 14),
              decoration: InputDecoration(
                hintText: 'Add caption and tags (#rant #tech #campus)...',
                hintStyle: const TextStyle(color: RiffTheme.textMuted),
                filled: true,
                fillColor: RiffTheme.surface,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: RiffTheme.surfaceBorder),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: RiffTheme.surfaceBorder),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IdentityCard extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;
  final bool isActive;
  final Color color;
  final VoidCallback onTap;

  const _IdentityCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isActive,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? color.withValues(alpha: 0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive ? color : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Text(icon, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: isActive ? Colors.white : RiffTheme.textSecondary,
                      fontWeight: FontWeight.w900,
                      fontSize: 12.5,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: isActive ? color : RiffTheme.textMuted,
                      fontWeight: FontWeight.w700,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FormatTab extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _FormatTab({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? RiffTheme.neonYellow : RiffTheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isActive ? RiffTheme.neonYellow : RiffTheme.surfaceBorder,
              width: 1,
            ),
          ),
          child: Column(
            children: [
              Icon(icon, size: 20, color: isActive ? Colors.black : Colors.white),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: isActive ? Colors.black : Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 10,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
