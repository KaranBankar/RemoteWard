import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/google_mark.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  late final AnimationController _entrance;
  late final AnimationController _ambient;

  @override
  void initState() {
    super.initState();
    _entrance = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..forward();
    _ambient = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _entrance.dispose();
    _ambient.dispose();
    super.dispose();
  }

  Animation<double> _slice(double start, double end, {Curve curve = Curves.easeOutCubic}) {
    return CurvedAnimation(
      parent: _entrance,
      curve: Interval(start, end, curve: curve),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      body: Stack(
        children: [
          _AmbientBackdrop(animation: _ambient),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Reveal(
                    animation: _slice(0, 0.4),
                    child: const _Wordmark(),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 24),
                          _Reveal(
                            animation: _slice(0.12, 0.56),
                            child: Text(
                              'Feedback, held on this device.',
                              style: text.headlineLarge,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _Reveal(
                            animation: _slice(0.24, 0.68),
                            child: Text(
                              'Sign in with the owner Google account. Then record who reported it, what broke, and the proof.',
                              style: text.bodyLarge?.copyWith(color: AppColors.inkSoft),
                            ),
                          ),
                          const SizedBox(height: 32),
                          _Reveal(
                            animation: _slice(0.36, 0.86, curve: Curves.easeOutBack),
                            child: _FloatingCardStack(ambient: _ambient),
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
                  _Reveal(
                    animation: _slice(0.55, 1),
                    child: const _SignInBlock(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AmbientBackdrop extends StatelessWidget {
  const _AmbientBackdrop({required this.animation});

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, _) {
          final angle = animation.value * 2 * math.pi;
          final dx = math.cos(angle) * 18;
          final dy = math.sin(angle) * 14;
          return Stack(
            children: [
              Positioned(
                top: -80 + dy,
                right: -60 + dx,
                child: _GlowOrb(
                  size: 260,
                  color: AppColors.moss.withValues(alpha: 0.28),
                ),
              ),
              Positioned(
                bottom: 120 - dy,
                left: -90 - dx,
                child: _GlowOrb(
                  size: 240,
                  color: AppColors.pine.withValues(alpha: 0.08),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, color.withValues(alpha: 0)],
        ),
      ),
    );
  }
}

class _Reveal extends StatelessWidget {
  const _Reveal({required this.animation, required this.child});

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, child) {
        final t = animation.value.clamp(0.0, 1.0);
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - animation.value) * 22),
            child: child,
          ),
        );
      },
    );
  }
}

class _Wordmark extends StatelessWidget {
  const _Wordmark();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.pine,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text(
            'W',
            style: TextStyle(
              color: AppColors.moss,
              fontWeight: FontWeight.w700,
              fontSize: 18,
              fontFamily: 'PlusJakartaSans',
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          'REMOTE WARD',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            letterSpacing: 1.6,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}

class _FloatingCardStack extends StatelessWidget {
  const _FloatingCardStack({required this.ambient});

  final Animation<double> ambient;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return AnimatedBuilder(
      animation: ambient,
      builder: (context, _) {
        final wave = math.sin(ambient.value * 2 * math.pi);
        final pulse = (math.sin(ambient.value * 4 * math.pi) + 1) / 2;
        return SizedBox(
          height: 176,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: 16 - wave * 3,
                left: 14,
                right: 14,
                child: Transform.rotate(
                  angle: 0.032 + wave * 0.008,
                  child: Container(
                    height: 138,
                    decoration: BoxDecoration(
                      color: AppColors.pine.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(22),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: wave * 6,
                left: 0,
                right: 0,
                child: Transform.rotate(
                  angle: -0.025 + wave * 0.01,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: AppColors.line),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.ink.withValues(alpha: 0.08),
                          blurRadius: 28,
                          offset: Offset(0, 14 - wave * 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 9,
                              height: 9,
                              decoration: BoxDecoration(
                                color: AppColors.moss,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.moss.withValues(
                                      alpha: 0.35 + pulse * 0.55,
                                    ),
                                    blurRadius: 6 + pulse * 8,
                                    spreadRadius: pulse * 2,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'SAMPLE ENTRY',
                              style: text.labelLarge?.copyWith(
                                fontSize: 11,
                                letterSpacing: 1.3,
                                color: AppColors.inkSoft,
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.paper,
                                borderRadius: BorderRadius.circular(99),
                              ),
                              child: Text(
                                'ON DEVICE',
                                style: text.labelLarge?.copyWith(
                                  fontSize: 10,
                                  color: AppColors.pine,
                                  letterSpacing: 0.8,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'Payment screen freezes on submit.',
                          style: text.titleMedium,
                        ),
                        const SizedBox(height: 12),
                        Container(
                          height: 8,
                          width: 185,
                          decoration: BoxDecoration(
                            color: AppColors.paperDeep,
                            borderRadius: BorderRadius.circular(99),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 8,
                          width: 125,
                          decoration: BoxDecoration(
                            color: AppColors.paperDeep,
                            borderRadius: BorderRadius.circular(99),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SignInBlock extends StatefulWidget {
  const _SignInBlock();

  @override
  State<_SignInBlock> createState() => _SignInBlockState();
}

class _SignInBlockState extends State<_SignInBlock> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final busy = state.status == AuthStatus.authenticating;
        final text = Theme.of(context).textTheme;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (state.error != null) ...[
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.dangerSoft,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: SelectableText(
                  state.error!,
                  style: text.bodyMedium?.copyWith(
                    color: AppColors.danger,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 14),
            ],
            AnimatedScale(
              scale: _pressed ? 0.97 : 1,
              duration: const Duration(milliseconds: 120),
              curve: Curves.easeOutCubic,
              child: SizedBox(
                height: 56,
                child: OutlinedButton(
                  onPressed: busy
                      ? null
                      : () => context.read<AuthBloc>().add(const SignInRequested()),
                  onHover: (_) {},
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColors.card,
                    foregroundColor: AppColors.ink,
                    side: const BorderSide(color: AppColors.line),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    textStyle: const TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: Listener(
                    onPointerDown: (_) => setState(() => _pressed = true),
                    onPointerUp: (_) => setState(() => _pressed = false),
                    onPointerCancel: (_) => setState(() => _pressed = false),
                    child: busy
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.4,
                              color: AppColors.pine,
                            ),
                          )
                        : const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GoogleMark(),
                              SizedBox(width: 12),
                              Text('Continue with Google'),
                            ],
                          ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Only the signed-in device owner can collect and export.',
              textAlign: TextAlign.center,
              style: text.bodyMedium,
            ),
          ],
        );
      },
    );
  }
}
