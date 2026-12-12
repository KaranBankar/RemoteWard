import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class FlowScaffold extends StatelessWidget {
  const FlowScaffold({
    super.key,
    required this.stepIndex,
    required this.kicker,
    required this.title,
    required this.subtitle,
    required this.body,
    required this.footer,
    this.onBack,
  });

  final int stepIndex;
  final String kicker;
  final String title;
  final String subtitle;
  final Widget body;
  final Widget footer;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (onBack != null) ...[
                    _BackButton(onPressed: onBack!),
                    const SizedBox(width: 12),
                  ],
                  Expanded(child: _StepBars(index: stepIndex)),
                ],
              ),
              const SizedBox(height: 18),
              Text(
                kicker.toUpperCase(),
                style: text.labelLarge?.copyWith(
                  color: AppColors.pine,
                  letterSpacing: 1.4,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 6),
              Text(title, style: text.headlineMedium),
              const SizedBox(height: 8),
              Text(subtitle, style: text.bodyMedium),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 12),
            child: body,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: footer,
        ),
      ],
    );
  }
}

class _StepBars extends StatelessWidget {
  const _StepBars({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < 3; i++) ...[
          if (i > 0) const SizedBox(width: 6),
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              height: 4,
              decoration: BoxDecoration(
                color: i <= index ? AppColors.pine : AppColors.line,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.card,
      shape: const CircleBorder(side: BorderSide(color: AppColors.line)),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: const SizedBox(
          width: 36,
          height: 36,
          child: Icon(Icons.arrow_back_rounded, size: 18),
        ),
      ),
    );
  }
}
