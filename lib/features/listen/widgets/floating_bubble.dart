import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../providers/listen_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class FloatingBubble extends StatefulWidget {
  const FloatingBubble({super.key});

  @override
  State<FloatingBubble> createState() => _FloatingBubbleState();
}

class _FloatingBubbleState extends State<FloatingBubble> {
  Offset _position = const Offset(20, 120);

  @override
  Widget build(BuildContext context) {
    return Consumer<ListenProvider>(
      builder: (_, listen, _) {
        if (!listen.bubbleVisible) return const SizedBox.shrink();

        return Positioned(
          left: _position.dx,
          top: _position.dy,
          child: GestureDetector(
            onPanUpdate: (details) {
              setState(() {
                _position = Offset(
                  (_position.dx + details.delta.dx).clamp(0, MediaQuery.of(context).size.width - 220),
                  (_position.dy + details.delta.dy).clamp(0, MediaQuery.of(context).size.height - 200),
                );
              });
            },
            child: listen.bubbleExpanded
                ? _ExpandedPanel(onCollapse: listen.toggleBubbleExpand)
                : _CollapsedBubble(
                    isRecording: listen.isRecording,
                    onTap: listen.toggleBubbleExpand,
                  ),
          ).animate().scale(duration: 200.ms, curve: Curves.easeOutBack),
        );
      },
    );
  }
}

class _CollapsedBubble extends StatelessWidget {
  final bool isRecording;
  final VoidCallback onTap;

  const _CollapsedBubble({required this.isRecording, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 58,
        height: 58,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: AppColors.accentGradient,
          boxShadow: [
            BoxShadow(
              color: AppColors.accent.withValues(alpha: 0.5),
              blurRadius: 16,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Icon(Icons.graphic_eq_rounded, color: Colors.white, size: 26),
            if (isRecording)
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    color: AppColors.error,
                    shape: BoxShape.circle,
                  ),
                )
                    .animate(onPlay: (c) => c.repeat())
                    .fadeIn(duration: 600.ms)
                    .then()
                    .fadeOut(duration: 600.ms),
              ),
          ],
        ),
      ),
    );
  }
}

class _ExpandedPanel extends StatelessWidget {
  final VoidCallback onCollapse;

  const _ExpandedPanel({required this.onCollapse});

  @override
  Widget build(BuildContext context) {
    return Consumer<ListenProvider>(
      builder: (_, listen, _) {
        return Container(
          width: 280,
          constraints: const BoxConstraints(maxHeight: 360),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.glassBorder),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.4),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _PanelHeader(onCollapse: onCollapse, isRecording: listen.isRecording),
              if (listen.transcript.isNotEmpty) ...[
                const Divider(height: 1, color: AppColors.divider),
                _TranscriptSection(transcript: listen.transcript),
              ],
              if (listen.insights.isNotEmpty) ...[
                const Divider(height: 1, color: AppColors.divider),
                _InsightsList(insights: listen.insights),
              ],
              if (listen.insights.isEmpty && listen.transcript.isEmpty)
                _EmptyState(isRecording: listen.isRecording),
            ],
          ),
        );
      },
    );
  }
}

class _PanelHeader extends StatelessWidget {
  final VoidCallback onCollapse;
  final bool isRecording;

  const _PanelHeader({required this.onCollapse, required this.isRecording});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: isRecording ? AppColors.error : AppColors.textTertiary,
              shape: BoxShape.circle,
            ),
          )
              .animate(onPlay: (c) => isRecording ? c.repeat() : null)
              .custom(
                duration: 800.ms,
                builder: (_, value, child) => Opacity(
                  opacity: isRecording ? (0.4 + 0.6 * value) : 1,
                  child: child,
                ),
              ),
          const SizedBox(width: 8),
          Text(
            isRecording ? 'Listening...' : 'Cortify',
            style: AppTextStyles.titleMedium.copyWith(fontSize: 14),
          ),
          const Spacer(),
          GestureDetector(
            onTap: onCollapse,
            child: const Icon(Icons.keyboard_arrow_down_rounded,
                color: AppColors.textSecondary, size: 22),
          ),
        ],
      ),
    );
  }
}

class _TranscriptSection extends StatelessWidget {
  final String transcript;

  const _TranscriptSection({required this.transcript});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('TRANSCRIPT', style: AppTextStyles.label),
          const SizedBox(height: 6),
          Text(
            transcript,
            style: AppTextStyles.bodyMedium.copyWith(fontSize: 13),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _InsightsList extends StatelessWidget {
  final List<LiveInsight> insights;

  const _InsightsList({required this.insights});

  @override
  Widget build(BuildContext context) {
    final display = insights.take(3).toList();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('INSIGHTS', style: AppTextStyles.label),
          const SizedBox(height: 8),
          ...display.map((i) => _InsightRow(insight: i)),
        ],
      ),
    );
  }
}

class _InsightRow extends StatelessWidget {
  final LiveInsight insight;

  const _InsightRow({required this.insight});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 5),
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.accent,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              insight.text,
              style: AppTextStyles.bodyMedium.copyWith(fontSize: 12),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.05, end: 0);
  }
}

class _EmptyState extends StatelessWidget {
  final bool isRecording;

  const _EmptyState({required this.isRecording});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Icon(
            isRecording ? Icons.graphic_eq_rounded : Icons.mic_off_rounded,
            color: AppColors.textTertiary,
            size: 32,
          ),
          const SizedBox(height: 8),
          Text(
            isRecording ? 'Capturing audio...' : 'Tap mic to start',
            style: AppTextStyles.bodyMedium.copyWith(fontSize: 13),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
