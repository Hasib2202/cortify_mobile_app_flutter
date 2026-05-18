import 'package:flutter/material.dart';

class CircularArtBadge extends StatelessWidget {
  final double size;
  final List<Color> colors;
  final Widget child;

  const CircularArtBadge({
    super.key,
    required this.size,
    required this.colors,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.12),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.last.withValues(alpha: 0.18),
            blurRadius: 30,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: child,
    );
  }
}

class RobotAvatarArt extends StatelessWidget {
  final bool compact;

  const RobotAvatarArt({super.key, this.compact = false});

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.contain,
      child: SizedBox(
        width: compact ? 124 : 180,
        height: compact ? 124 : 190,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              top: compact ? 8 : 10,
              child: Container(
                width: compact ? 84 : 116,
                height: compact ? 68 : 92,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                  gradient: const LinearGradient(
                    colors: [Color(0xFFF4F5F8), Color(0xFFB8BAC7)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Container(
                    width: compact ? 46 : 64,
                    height: compact ? 30 : 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D1019),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: const [
                        _Eye(),
                        _Eye(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: compact ? 8 : 14,
              top: compact ? 24 : 28,
              child: Transform.rotate(
                angle: -0.28,
                child: _Limb(width: compact ? 18 : 22, height: compact ? 44 : 56),
              ),
            ),
            Positioned(
              right: compact ? 8 : 14,
              top: compact ? 24 : 28,
              child: Transform.rotate(
                angle: 0.28,
                child: _Limb(width: compact ? 18 : 22, height: compact ? 44 : 56),
              ),
            ),
            Positioned(
              top: compact ? 62 : 84,
              child: Container(
                width: compact ? 72 : 100,
                height: compact ? 56 : 78,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                  gradient: const LinearGradient(
                    colors: [Color(0xFFF5F6FA), Color(0xFFBABCC8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    margin: EdgeInsets.only(bottom: compact ? 10 : 14),
                    width: compact ? 38 : 58,
                    height: 2.4,
                    decoration: BoxDecoration(
                      color: const Color(0xFF53D7FF),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: compact ? 4 : 8,
              child: ClipPath(
                clipper: _TailClipper(),
                child: Container(
                  width: compact ? 40 : 54,
                  height: compact ? 34 : 44,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFF1F3F8), Color(0xFFC3C6D2)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VrHeadsetArt extends StatelessWidget {
  const VrHeadsetArt({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          top: 22,
          child: Container(
            width: 94,
            height: 64,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              gradient: const LinearGradient(
                colors: [Color(0xFFFDFDFE), Color(0xFFE4D8D0)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
        Positioned(
          top: 52,
          child: Container(
            width: 86,
            height: 28,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: const Color(0xFF12131A),
            ),
          ),
        ),
        Positioned(
          left: 14,
          top: 38,
          child: Transform.rotate(
            angle: -0.65,
            child: Container(
              width: 22,
              height: 46,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.white.withValues(alpha: 0.7),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class AiChipArt extends StatelessWidget {
  const AiChipArt({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Align(
          alignment: Alignment.centerLeft,
          child: RobotAvatarArt(compact: true),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: [Color(0xFF67E8F9), Color(0xFF7C8CFF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF67E8F9).withValues(alpha: 0.24),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Center(
              child: Text(
                'AI',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 24,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Eye extends StatelessWidget {
  const _Eye();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 12,
      decoration: BoxDecoration(
        color: const Color(0xFF5EE5FF),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}

class _Limb extends StatelessWidget {
  final double width;
  final double height;

  const _Limb({required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Color(0xFFF2F3F8), Color(0xFFB5B8C5)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
    );
  }
}

class _TailClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path()
      ..moveTo(size.width * 0.12, 0)
      ..quadraticBezierTo(size.width * 0.5, size.height * 0.25, size.width * 0.88, 0)
      ..lineTo(size.width * 0.62, size.height)
      ..quadraticBezierTo(size.width * 0.5, size.height * 0.92, size.width * 0.38, size.height)
      ..close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
