import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_text_styles.dart';
import '../widgets/auth_art.dart';
import '../widgets/auth_background.dart';
import '../widgets/auth_cta_button.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthBackground(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
        child: Column(
          children: [
            const SizedBox(height: 24),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _HeroCluster().animate().fadeIn(duration: 500.ms).scale(
                            duration: 700.ms,
                            curve: Curves.easeOutBack,
                          ),
                      const SizedBox(height: 30),
                      const _PagerDots()
                          .animate()
                          .fadeIn(delay: 150.ms, duration: 400.ms),
                      const SizedBox(height: 22),
                      Text(
                        'Organize Your\nWork with Cortify',
                        style: AppTextStyles.displayLarge.copyWith(
                          fontSize: 23,
                          height: 1.18,
                          fontWeight: FontWeight.w800,
                        ),
                        textAlign: TextAlign.center,
                      )
                          .animate()
                          .fadeIn(delay: 180.ms, duration: 500.ms)
                          .slideY(begin: 0.08, end: 0),
                      const SizedBox(height: 14),
                      Text(
                        'Stay sharp with an AI assistant that keeps your meetings, ideas, and next actions in focus.',
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontSize: 14.5,
                          color: Colors.white.withValues(alpha: 0.72),
                          height: 1.55,
                        ),
                        textAlign: TextAlign.center,
                      )
                          .animate()
                          .fadeIn(delay: 260.ms, duration: 500.ms),
                    ],
                  ),
                ),
              ),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: AuthPrimaryButton(
                label: 'Get started',
                onTap: () => context.go('/login'),
              ).animate().fadeIn(delay: 340.ms, duration: 500.ms).slideY(
                    begin: 0.12,
                    end: 0,
                  ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

class _HeroCluster extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      height: 340,
      child: Stack(
        clipBehavior: Clip.none,
        children: const [
          Positioned(
            left: 16,
            top: 0,
            child: CircularArtBadge(
              size: 180,
              colors: [Color(0xFFD8F2FF), Color(0xFFE2F8C9)],
              child: RobotAvatarArt(),
            ),
          ),
          Positioned(
            right: 14,
            top: 112,
            child: CircularArtBadge(
              size: 126,
              colors: [Color(0xFFFFCFD8), Color(0xFFD0A7FF)],
              child: AiChipArt(),
            ),
          ),
          Positioned(
            left: 40,
            bottom: 6,
            child: CircularArtBadge(
              size: 132,
              colors: [Color(0xFFFFF5B9), Color(0xFFFFC3C5)],
              child: VrHeadsetArt(),
            ),
          ),
        ],
      ),
    );
  }
}

class _PagerDots extends StatelessWidget {
  const _PagerDots();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _dot(false),
        const SizedBox(width: 6),
        _dot(false),
        const SizedBox(width: 6),
        _dot(true),
      ],
    );
  }

  Widget _dot(bool active) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: active ? 18 : 7,
      height: 7,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(99),
        color: active ? const Color(0xFFFFDFC8) : Colors.white.withValues(alpha: 0.28),
      ),
    );
  }
}
