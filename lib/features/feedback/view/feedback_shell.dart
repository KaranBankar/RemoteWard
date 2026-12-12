import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/feedback_bloc.dart';
import '../bloc/feedback_event.dart';
import '../bloc/feedback_state.dart';
import 'bug_description_screen.dart';
import 'media_collection_screen.dart';
import 'owner_header.dart';
import 'thank_you_screen.dart';
import 'user_details_screen.dart';

class FeedbackShell extends StatefulWidget {
  const FeedbackShell({super.key});

  @override
  State<FeedbackShell> createState() => _FeedbackShellState();
}

class _FeedbackShellState extends State<FeedbackShell> {
  FeedbackStep _previousStep = FeedbackStep.details;
  bool _forward = true;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FeedbackBloc, FeedbackState>(
      listenWhen: (previous, next) =>
          previous.messageId != next.messageId && next.message != null,
      listener: (context, state) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(state.message!)));
      },
      buildWhen: (previous, next) => previous.step != next.step,
      builder: (context, state) {
        if (state.step != _previousStep) {
          _forward = state.step.index >= _previousStep.index;
          _previousStep = state.step;
        }
        return PopScope(
          canPop: state.step == FeedbackStep.details,
          onPopInvokedWithResult: (didPop, _) {
            if (didPop) return;
            final bloc = context.read<FeedbackBloc>();
            if (bloc.state.step == FeedbackStep.thanks) {
              bloc.add(const AnotherEntryRequested());
            } else {
              bloc.add(const StepBackRequested());
            }
          },
          child: Scaffold(
            resizeToAvoidBottomInset: true,
            body: SafeArea(
              child: Column(
                children: [
                  if (state.step != FeedbackStep.thanks) const OwnerHeader(),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 420),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      layoutBuilder: (current, previous) {
                        return Stack(
                          fit: StackFit.expand,
                          children: [
                            ...previous,
                            ?current,
                          ],
                        );
                      },
                      transitionBuilder: (child, animation) {
                        final isIncoming = child.key == _keyFor(state.step);
                        final dx = _forward ? 0.08 : -0.08;
                        final begin = isIncoming ? Offset(dx, 0) : Offset(-dx, 0);
                        final slide = Tween<Offset>(
                          begin: begin,
                          end: Offset.zero,
                        ).animate(animation);
                        final scale = Tween<double>(
                          begin: isIncoming ? 0.985 : 1.0,
                          end: 1.0,
                        ).animate(animation);
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: slide,
                            child: ScaleTransition(scale: scale, child: child),
                          ),
                        );
                      },
                      child: switch (state.step) {
                        FeedbackStep.details => const UserDetailsScreen(
                          key: ValueKey('details'),
                        ),
                        FeedbackStep.bug => const BugDescriptionScreen(
                          key: ValueKey('bug'),
                        ),
                        FeedbackStep.media => const MediaCollectionScreen(
                          key: ValueKey('media'),
                        ),
                        FeedbackStep.thanks => const ThankYouScreen(
                          key: ValueKey('thanks'),
                        ),
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Key _keyFor(FeedbackStep step) => switch (step) {
    FeedbackStep.details => const ValueKey('details'),
    FeedbackStep.bug => const ValueKey('bug'),
    FeedbackStep.media => const ValueKey('media'),
    FeedbackStep.thanks => const ValueKey('thanks'),
  };
}
