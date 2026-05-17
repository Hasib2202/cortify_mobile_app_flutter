import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              children: [
                const Spacer(flex: 2),
                _buildLogo(),
                const SizedBox(height: 32),
                _buildHeadline(),
                const Spacer(flex: 3),
                _buildGoogleButton(context),
                const SizedBox(height: 16),
                _buildError(),
                const Spacer(flex: 1),
                _buildFooter(),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 90,
      height: 90,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.accentGradient,
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withValues(alpha: 0.45),
            blurRadius: 36,
            spreadRadius: 6,
          ),
        ],
      ),
      child: const Icon(Icons.graphic_eq_rounded, size: 46, color: Colors.white),
    )
        .animate()
        .scale(duration: 600.ms, curve: Curves.easeOutBack)
        .fadeIn(duration: 400.ms);
  }

  Widget _buildHeadline() {
    return Column(
      children: [
        Text(
          'CORTIFY',
          style: AppTextStyles.displayMedium.copyWith(letterSpacing: 6),
          textAlign: TextAlign.center,
        )
            .animate()
            .fadeIn(delay: 200.ms, duration: 500.ms)
            .slideY(begin: 0.2, end: 0),
        const SizedBox(height: 10),
        Text(
          'Real-time conversation intelligence',
          style: AppTextStyles.bodyMedium,
          textAlign: TextAlign.center,
        )
            .animate()
            .fadeIn(delay: 350.ms, duration: 500.ms),
      ],
    );
  }

  Widget _buildGoogleButton(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (_, auth, _) {
        final isLoading = auth.status == AuthStatus.loading;
        return GestureDetector(
          onTap: isLoading ? null : () => auth.signInWithGoogle(),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: double.infinity,
            height: 56,
            decoration: BoxDecoration(
              color: isLoading ? AppColors.glassWhite : Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isLoading)
                  const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.accent,
                    ),
                  )
                else ...[
                  _GoogleLogo(),
                  const SizedBox(width: 12),
                  const Text(
                    'Continue with Google',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1F1F1F),
                      letterSpacing: 0.1,
                    ),
                  ),
                ],
              ],
            ),
          ),
        )
            .animate()
            .fadeIn(delay: 500.ms, duration: 500.ms)
            .slideY(begin: 0.1, end: 0);
      },
    );
  }

  Widget _buildError() {
    return Consumer<AuthProvider>(
      builder: (_, auth, _) {
        final err = auth.error;
        if (err == null) return const SizedBox.shrink();
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.error.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              const Icon(Icons.error_outline_rounded, color: AppColors.error, size: 16),
              const SizedBox(width: 8),
              Expanded(
                child: Text(err,
                    style: AppTextStyles.caption.copyWith(color: AppColors.error)),
              ),
            ],
          ),
        ).animate().fadeIn(duration: 300.ms).shake(hz: 2, offset: const Offset(4, 0));
      },
    );
  }

  Widget _buildFooter() {
    return Text(
      'By continuing you agree to our Terms of Service\nand Privacy Policy',
      style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary),
      textAlign: TextAlign.center,
    ).animate().fadeIn(delay: 700.ms, duration: 500.ms);
  }
}

class _GoogleLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 22,
      height: 22,
      child: CustomPaint(painter: _GoogleLogoPainter()),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Blue arc (top-right)
    final blue = Paint()..color = const Color(0xFF4285F4)..style = PaintingStyle.stroke..strokeWidth = size.width * 0.18..strokeCap = StrokeCap.round;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius * 0.72), -0.5, 2.3, false, blue);

    // Red arc (top-left)
    final red = Paint()..color = const Color(0xFFEA4335)..style = PaintingStyle.stroke..strokeWidth = size.width * 0.18..strokeCap = StrokeCap.round;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius * 0.72), 3.85, 1.6, false, red);

    // Yellow arc (bottom)
    final yellow = Paint()..color = const Color(0xFFFBBC05)..style = PaintingStyle.stroke..strokeWidth = size.width * 0.18..strokeCap = StrokeCap.round;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius * 0.72), 2.3, 1.55, false, yellow);

    // Blue horizontal bar
    final blueFill = Paint()..color = const Color(0xFF4285F4)..strokeWidth = size.width * 0.18..strokeCap = StrokeCap.round..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(center.dx, center.dy),
      Offset(center.dx + radius * 0.72, center.dy),
      blueFill,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
