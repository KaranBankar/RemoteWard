import 'package:equatable/equatable.dart';

import '../../../data/models/picked_media.dart';

sealed class FeedbackEvent extends Equatable {
  const FeedbackEvent();

  @override
  List<Object?> get props => const [];
}

final class FeedbackOpened extends FeedbackEvent {
  const FeedbackOpened();
}

final class DetailsContinued extends FeedbackEvent {
  const DetailsContinued({
    required this.name,
    required this.email,
    required this.contact,
  });

  final String name;
  final String email;
  final String contact;

  @override
  List<Object?> get props => [name, email, contact];
}

final class BugContinued extends FeedbackEvent {
  const BugContinued({
    required this.title,
    required this.category,
    required this.description,
  });

  final String title;
  final String category;
  final String description;

  @override
  List<Object?> get props => [title, category, description];
}

final class StepBackRequested extends FeedbackEvent {
  const StepBackRequested();
}

final class MediaAdded extends FeedbackEvent {
  const MediaAdded(this.items);

  final List<PickedMedia> items;

  @override
  List<Object?> get props => [items];
}

final class MediaRemoved extends FeedbackEvent {
  const MediaRemoved(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}

final class SubmitRequested extends FeedbackEvent {
  const SubmitRequested();
}

final class AnotherEntryRequested extends FeedbackEvent {
  const AnotherEntryRequested();
}

final class RedirectTicked extends FeedbackEvent {
  const RedirectTicked();
}
