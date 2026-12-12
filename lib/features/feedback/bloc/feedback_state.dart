import 'package:equatable/equatable.dart';

import '../../../data/models/feedback_draft.dart';

enum FeedbackStep { details, bug, media, thanks }

class FeedbackState extends Equatable {
  const FeedbackState({
    this.step = FeedbackStep.details,
    this.draft = const FeedbackDraft(),
    this.errors = const {},
    this.submitting = false,
    this.savedCount = 0,
    this.countReady = false,
    this.secondsLeft = 0,
    this.message,
    this.messageId = 0,
  });

  final FeedbackStep step;
  final FeedbackDraft draft;
  final Map<String, String> errors;
  final bool submitting;
  final int savedCount;
  final bool countReady;
  final int secondsLeft;
  final String? message;
  final int messageId;

  FeedbackState copyWith({
    FeedbackStep? step,
    FeedbackDraft? draft,
    Map<String, String>? errors,
    bool? submitting,
    int? savedCount,
    bool? countReady,
    int? secondsLeft,
    String? message,
    int? messageId,
    bool clearMessage = false,
  }) {
    return FeedbackState(
      step: step ?? this.step,
      draft: draft ?? this.draft,
      errors: errors ?? this.errors,
      submitting: submitting ?? this.submitting,
      savedCount: savedCount ?? this.savedCount,
      countReady: countReady ?? this.countReady,
      secondsLeft: secondsLeft ?? this.secondsLeft,
      message: clearMessage ? null : (message ?? this.message),
      messageId: messageId ?? this.messageId,
    );
  }

  @override
  List<Object?> get props => [
    step,
    draft,
    errors,
    submitting,
    savedCount,
    countReady,
    secondsLeft,
    message,
    messageId,
  ];
}
