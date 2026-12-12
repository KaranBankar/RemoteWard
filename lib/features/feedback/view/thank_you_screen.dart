import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/primary_button.dart';
import '../bloc/feedback_bloc.dart';
import '../bloc/feedback_event.dart';

class ThankYouScreen extends StatefulWidget {
  const ThankYouScreen({super.key});

  @override
  State<ThankYouScreen> createState() => _ThankYouScreenState();
}

class _ThankYouScreenState extends State<ThankYouScreen>
    with TickerProviderStateMixin {
  late final AnimationController _countdown;
  late final AnimationController _ripple;

  @override
  void initState() {
    super.initState();
    HapticFeedback.mediumImpact();
    _countdown = AnimationController(
      vsync: this,
      duration: const Duration(seconds: AppConstants.thankYouRedirectSeconds),
    )..forward();
    _ripple = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
  }

  @override
  void dispose() {
    _countdown.dispose();
    _ripple.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final seconds = context.select<FeedbackBloc, int>(
      (bloc) => bloc.state.secondsLeft,
    );
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        children: [
          const Spacer(flex: 3),
          SizedBox(
            width: 170,
            height: 170,
            child: Stack(
              alignment: Alignment.center,
              children: [
                AnimatedBuilder(
                  animation: _ripple,
                  builder: (context, _) {
                    final scale = 1.0 + _ripple.value * 0.45;
                    final opacity = (1.0 - _ripple.value) * 0.25;
                    return Transform.scale(
                      scale: scale,
                      child: Container(
                        width: 116,
                        height: 116,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.pine.withValues(alpha: opacity),
                            width: 2,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                AnimatedBuilder(
                  animation: _countdown,
                  builder: (context, _) {
                    return SizedBox(
                      width: 132,
                      height: 132,
                      child: CircularProgressIndicator(
                        value: 1.0 - _countdown.value,
                        strokeWidth: 3.5,
                        backgroundColor: AppColors.line,
                        valueColor: const AlwaysStoppedAnimation(AppColors.pine),
                      ),
                    );
                  },
                ),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.6, end: 1),
                  duration: const Duration(milliseconds: 680),
                  curve: Curves.elasticOut,
                  builder: (context, scale, child) {
                    return Transform.scale(scale: scale, child: child);
                  },
                  child: Container(
                    width: 112,
                    height: 112,
                    decoration: const BoxDecoration(
                      color: AppColors.pine,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      color: AppColors.moss,
                      size: 56,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text('Saved.', style: text.headlineLarge, textAlign: TextAlign.center),
          const SizedBox(height: 10),
          Text(
            seconds <= 1
                ? 'Opening a fresh entry.'
                : 'Next person in $seconds seconds.',
            textAlign: TextAlign.center,
            style: text.bodyLarge?.copyWith(color: AppColors.inkSoft),
          ),
          const Spacer(flex: 4),
          PrimaryButton(
            label: 'Start next entry',
            onPressed: () {
              context.read<FeedbackBloc>().add(const AnotherEntryRequested());
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
