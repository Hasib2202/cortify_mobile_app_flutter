import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../providers/listen_provider.dart';
import '../widgets/floating_bubble.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class ListenScreen extends StatelessWidget {
  const ListenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ListenProvider(),
      child: const _ListenScreenBody(),
    );
  }
}

class _ListenScreenBody extends StatelessWidget {
  const _ListenScreenBody();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Container(decoration: const BoxDecoration(gradient: AppColors.backgroundGradient)),
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(context),
                Expanded(child: _buildContent(context)),
              ],
            ),
          ),
          const FloatingBubble(),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Listen & Analyze', style: AppTextStyles.titleLarge),
              Text('Real-time conversation intelligence', style: AppTextStyles.caption),
            ],
          ),
          const Spacer(),
          Consumer<ListenProvider>(
            builder: (_, listen, _) => listen.isRecording
                ? TextButton.icon(
                    onPressed: listen.toggleBubble,
                    icon: const Icon(Icons.picture_in_picture_rounded, size: 16),
                    label: const Text('Bubble'),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.accent,
                      textStyle: const TextStyle(fontSize: 13),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Consumer<ListenProvider>(
      builder: (_, listen, _) {
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 24),
              _MicButton(listen: listen),
              const SizedBox(height: 32),
              _StatusCard(listen: listen),
              const SizedBox(height: 24),
              if (listen.insights.isNotEmpty) _InsightsCard(insights: listen.insights),
              const SizedBox(height: 100),
            ],
          ),
        );
      },
    );
  }
}

class _MicButton extends StatelessWidget {
  final ListenProvider listen;

  const _MicButton({required this.listen});

  @override
  Widget build(BuildContext context) {
    final isRecording = listen.isRecording;

    return GestureDetector(
      onTap: isRecording ? listen.stopListening : listen.startListening,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: isRecording
              ? const LinearGradient(
                  colors: [Color(0xFFFF453A), Color(0xFFFF6B6B)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : AppColors.accentGradient,
          boxShadow: [
            BoxShadow(
              color: (isRecording ? AppColors.error : AppColors.accent).withValues(alpha: 0.45),
              blurRadius: isRecording ? 40 : 28,
              spreadRadius: isRecording ? 8 : 4,
            ),
          ],
        ),
        child: Icon(
          isRecording ? Icons.stop_rounded : Icons.mic_rounded,
          color: Colors.white,
          size: 52,
        ),
      )
          .animate(target: isRecording ? 1 : 0)
          .custom(
            duration: 1200.ms,
            curve: Curves.easeInOut,
            builder: (_, value, child) => Transform.scale(
              scale: 1.0 + 0.06 * value,
              child: child,
            ),
          ),
    ).animate().scale(duration: 400.ms, curve: Curves.easeOutBack);
  }
}

class _StatusCard extends StatelessWidget {
  final ListenProvider listen;

  const _StatusCard({required this.listen});

  @override
  Widget build(BuildContext context) {
    final isRecording = listen.isRecording;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.glassWhite,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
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
                    builder: (_, v, child) => Opacity(
                      opacity: isRecording ? (0.4 + 0.6 * v) : 1,
                      child: child,
                    ),
                  ),
              const SizedBox(width: 8),
              Text(
                isRecording ? 'Recording' : 'Ready',
                style: AppTextStyles.titleMedium.copyWith(
                  color: isRecording ? AppColors.error : AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            isRecording
                ? 'Capturing audio from microphone. Speak naturally — Cortify is listening.'
                : 'Tap the microphone to start analyzing your conversation, meeting, or any audio.',
            style: AppTextStyles.bodyMedium,
          ),
          if (listen.transcript.isNotEmpty) ...[
            const SizedBox(height: 16),
            const Divider(height: 1, color: AppColors.divider),
            const SizedBox(height: 12),
            Text('Transcript', style: AppTextStyles.label),
            const SizedBox(height: 6),
            Text(listen.transcript, style: AppTextStyles.bodyMedium),
          ],
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.05, end: 0);
  }
}

class _InsightsCard extends StatelessWidget {
  final List<LiveInsight> insights;

  const _InsightsCard({required this.insights});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.glassWhite,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.lightbulb_outline_rounded, color: AppColors.accent, size: 18),
              const SizedBox(width: 8),
              Text('Live Insights', style: AppTextStyles.titleMedium),
            ],
          ),
          const SizedBox(height: 14),
          ...insights.take(5).map((i) => _InsightItem(insight: i)),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms);
  }
}

class _InsightItem extends StatelessWidget {
  final LiveInsight insight;

  const _InsightItem({required this.insight});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6),
            width: 6,
            height: 6,
            decoration: const BoxDecoration(color: AppColors.accent, shape: BoxShape.circle),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(insight.text, style: AppTextStyles.bodyMedium)),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.05, end: 0);
  }
}
