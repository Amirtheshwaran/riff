import 'package:flutter/material.dart';
import 'package:riff/core/theme/riff_theme.dart';

class ResponsiveFrame extends StatelessWidget {
  final Widget child;
  const ResponsiveFrame({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Mobile edge-to-edge
        if (constraints.maxWidth <= 620) {
          return child;
        }

        // Desktop / Tablet Center Stage
        return Scaffold(
          backgroundColor: const Color(0xFF060608),
          body: Stack(
            children: [
              // Ambient subtle background glow
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: Alignment.center,
                      radius: 0.9,
                      colors: [
                        RiffTheme.electricPurple.withValues(alpha: 0.08),
                        RiffTheme.cyberCyan.withValues(alpha: 0.03),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              // Desktop Brand Bar
              Positioned(
                top: 24,
                left: 32,
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: RiffTheme.neonYellow,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'RIFF',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Live Web Client',
                      style: TextStyle(
                        color: RiffTheme.textMuted,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),

              // Centered Mobile Stage
              Center(
                child: Container(
                  width: 440,
                  height: constraints.maxHeight * 0.94,
                  constraints: const BoxConstraints(
                    maxHeight: 880,
                    minHeight: 640,
                  ),
                  decoration: BoxDecoration(
                    color: RiffTheme.background,
                    borderRadius: BorderRadius.circular(36),
                    border: Border.all(
                      color: RiffTheme.surfaceBorder,
                      width: 2.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.8),
                        blurRadius: 40,
                        offset: const Offset(0, 16),
                      ),
                      BoxShadow(
                        color: RiffTheme.neonYellow.withValues(alpha: 0.05),
                        blurRadius: 30,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: child,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
