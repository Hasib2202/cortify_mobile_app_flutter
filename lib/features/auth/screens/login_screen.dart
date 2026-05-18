import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../providers/auth_provider.dart';
import '../widgets/auth_art.dart';
import '../widgets/auth_background.dart';
import '../widgets/auth_cta_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static const String _serviceUnavailableMessage =
      'This service is not available right now.';

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true;
  String? _localError;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(_clearLocalErrorOnEdit);
    _passwordController.addListener(_clearLocalErrorOnEdit);
  }

  @override
  void dispose() {
    _emailController.removeListener(_clearLocalErrorOnEdit);
    _passwordController.removeListener(_clearLocalErrorOnEdit);
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _clearLocalErrorOnEdit() {
    if (_localError == null) return;
    setState(() {
      _localError = null;
    });
  }

  void _handleCreateAccount() {
    setState(() {
      _localError = _serviceUnavailableMessage;
    });
  }

  Future<void> _handleGoogleSignIn(AuthProvider auth) async {
    if (_localError != null) {
      setState(() {
        _localError = null;
      });
    }
    await auth.signInWithGoogle();
  }

  @override
  Widget build(BuildContext context) {
    return AuthBackground(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.only(top: 12),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - 12,
              ),
              child: Column(
                children: [
                  const SizedBox(height: 4),
                  const _HeroHeader(),
                  const SizedBox(height: 12),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child:
                        FrostedPanel(
                              padding: const EdgeInsets.fromLTRB(
                                18,
                                18,
                                18,
                                20,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Create Account',
                                    style: AppTextStyles.displayMedium.copyWith(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                  _InputField(
                                    label: 'E-mail',
                                    controller: _emailController,
                                    keyboardType: TextInputType.emailAddress,
                                    textInputAction: TextInputAction.next,
                                  ),
                                  const SizedBox(height: 12),
                                  _InputField(
                                    label: 'Password',
                                    controller: _passwordController,
                                    obscureText: _obscurePassword,
                                    textInputAction: TextInputAction.done,
                                    trailing: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          _obscurePassword = !_obscurePassword;
                                        });
                                      },
                                      child: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_off_outlined
                                            : Icons.visibility_outlined,
                                        color: Colors.white54,
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                  AuthPrimaryButton(
                                    label: 'Create Account',
                                    onTap: _handleCreateAccount,
                                  ),
                                  const SizedBox(height: 16),
                                  const _DividerLabel(),
                                  const SizedBox(height: 14),
                                  _SocialRow(onGoogleTap: _handleGoogleSignIn),
                                  const SizedBox(height: 18),
                                  _ErrorStack(localError: _localError),
                                  // Text.rich(
                                  //   TextSpan(
                                  //     text: 'Already have an account yet? ',
                                  //     style: AppTextStyles.caption.copyWith(
                                  //       color: Colors.white.withValues(
                                  //         alpha: 0.76,
                                  //       ),
                                  //     ),
                                  //     children: const [
                                  //       TextSpan(
                                  //         text: 'Log In',
                                  //         style: TextStyle(
                                  //           decoration:
                                  //               TextDecoration.underline,
                                  //           color: Colors.white,
                                  //           fontWeight: FontWeight.w600,
                                  //         ),
                                  //       ),
                                  //     ],
                                  //   ),
                                  //   textAlign: TextAlign.center,
                                  // ),
                                ],
                              ),
                            )
                            .animate()
                            .fadeIn(delay: 160.ms, duration: 500.ms)
                            .slideY(begin: 0.12, end: 0),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _HeroHeader extends StatelessWidget {
  const _HeroHeader();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 360,
      height: 286,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const Positioned(
            left: 24,
            top: 12,
            child: SizedBox(width: 180, height: 190, child: RobotAvatarArt()),
          ),
          Positioned(
            left: 156,
            top: 72,
            child: Row(
              children: [
                _bubbleDot(18),
                const SizedBox(width: 4),
                _bubbleDot(12),
              ],
            ),
          ),
          Positioned(
            right: 18,
            top: 84,
            child: Container(
              width: 174,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.18),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Text(
                'Hi! Welcome to your\npersonal Cortify AI',
                style: TextStyle(
                  color: Color(0xFF171717),
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  height: 1.3,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ).animate().fadeIn(duration: 460.ms).slideY(begin: 0.08, end: 0),
    );
  }

  Widget _bubbleDot(double size) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final Widget? trailing;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  const _InputField({
    required this.label,
    required this.controller,
    this.trailing,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.28),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyles.caption.copyWith(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.48),
                  ),
                ),
                const SizedBox(height: 2),
                TextField(
                  controller: controller,
                  obscureText: obscureText,
                  keyboardType: keyboardType,
                  textInputAction: textInputAction,
                  cursorColor: Colors.white,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.3,
                  ),
                  decoration: const InputDecoration(
                    isDense: true,
                    hintText: '',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    focusedErrorBorder: InputBorder.none,
                    filled: false,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: 10), trailing!],
        ],
      ),
    );
  }
}

class _DividerLabel extends StatelessWidget {
  const _DividerLabel();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _line()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'or',
            style: AppTextStyles.caption.copyWith(
              color: Colors.white.withValues(alpha: 0.52),
            ),
          ),
        ),
        Expanded(child: _line()),
      ],
    );
  }

  Widget _line() {
    return Container(height: 1, color: Colors.white.withValues(alpha: 0.12));
  }
}

class _SocialRow extends StatelessWidget {
  final Future<void> Function(AuthProvider auth) onGoogleTap;

  const _SocialRow({required this.onGoogleTap});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (_, auth, _) {
        final isLoading = auth.status == AuthStatus.loading;
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _SocialButton(
              label: 'G',
              onTap: isLoading ? null : () => onGoogleTap(auth),
              isLoading: isLoading,
            ),
            const SizedBox(width: 14),
            const _SocialButton(label: ''),
            const SizedBox(width: 14),
            const _SocialButton(label: 'f'),
          ],
        );
      },
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool isLoading;

  const _SocialButton({
    required this.label,
    this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 180),
        opacity: onTap == null ? 0.76 : 1,
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white.withValues(alpha: 0.12),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: Center(
            child: isLoading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Color(0xFFF3D0B6),
                    ),
                  )
                : Text(
                    label,
                    style: const TextStyle(
                      color: Color(0xFFF3D0B6),
                      fontWeight: FontWeight.w800,
                      fontSize: 20,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

class _ErrorStack extends StatelessWidget {
  final String? localError;

  const _ErrorStack({required this.localError});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (_, auth, _) {
        final providerError = auth.error;
        final cards = <Widget>[
          if (localError != null) _ErrorCard(message: localError!),
          if (providerError != null) _ErrorCard(message: providerError),
        ];

        if (cards.isEmpty) return const SizedBox(height: 8);

        return Column(children: [...cards, const SizedBox(height: 8)]);
      },
    );
  }
}

class _ErrorCard extends StatelessWidget {
  final String message;

  const _ErrorCard({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.error.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.error.withValues(alpha: 0.24)),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.error_outline_rounded,
                color: AppColors.error,
                size: 18,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  message,
                  style: AppTextStyles.caption.copyWith(color: Colors.white),
                ),
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(duration: 240.ms)
        .shake(hz: 2, offset: const Offset(4, 0));
  }
}
