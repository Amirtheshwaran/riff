import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riff/core/theme/riff_theme.dart';
import 'package:riff/core/widgets/responsive_frame.dart';

class RiffShell extends StatefulWidget {
  final Widget child;
  const RiffShell({super.key, required this.child});

  @override
  State<RiffShell> createState() => _RiffShellState();
}

class _RiffShellState extends State<RiffShell> {
  int _currentIndex = 0;

  void _onTabSelected(int index) {
    if (index == 2) {
      // Open Composer
      context.push('/compose');
      return;
    }

    setState(() => _currentIndex = index);
    switch (index) {
      case 0:
        context.go('/');
        break;
      case 1:
        context.go('/explore');
        break;
      case 3:
        context.go('/inbox');
        break;
      case 4:
        context.go('/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveFrame(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: widget.child,
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            color: RiffTheme.surface,
            border: Border(top: BorderSide(color: RiffTheme.surfaceBorder, width: 0.8)),
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 58,
              child: Row(
                children: [
                  _NavButton(
                    icon: Icons.home_filled,
                    label: 'FEED',
                    isActive: _currentIndex == 0,
                    onTap: () => _onTabSelected(0),
                  ),
                  _NavButton(
                    icon: Icons.explore_outlined,
                    label: 'EXPLORE',
                    isActive: _currentIndex == 1,
                    onTap: () => _onTabSelected(1),
                  ),

                  // Center Create (+) Button
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _onTabSelected(2),
                      behavior: HitTestBehavior.opaque,
                      child: Center(
                        child: Container(
                          width: 44,
                          height: 32,
                          decoration: BoxDecoration(
                            color: RiffTheme.neonYellow,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: RiffTheme.neonYellow.withValues(alpha: 0.4),
                                blurRadius: 10,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Icon(Icons.add, color: Colors.black, size: 22),
                        ),
                      ),
                    ),
                  ),

                  _NavButton(
                    icon: Icons.notifications_none_rounded,
                    label: 'INBOX',
                    isActive: _currentIndex == 3,
                    onTap: () => _onTabSelected(3),
                  ),
                  _NavButton(
                    icon: Icons.person_outline_rounded,
                    label: 'PROFILE',
                    isActive: _currentIndex == 4,
                    onTap: () => _onTabSelected(4),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavButton({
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
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isActive ? Colors.white : RiffTheme.textMuted,
              size: 22,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                color: isActive ? Colors.white : RiffTheme.textMuted,
                fontSize: 9.5,
                fontWeight: isActive ? FontWeight.w900 : FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
