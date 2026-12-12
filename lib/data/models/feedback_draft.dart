import 'package:equatable/equatable.dart';

import 'picked_media.dart';

class FeedbackDraft extends Equatable {
  const FeedbackDraft({
    this.name = '',
    this.email = '',
    this.contact = '',
    this.title = '',
    this.category = '',
    this.description = '',
    this.media = const [],
  });

  final String name;
  final String email;
  final String contact;
  final String title;
  final String category;
  final String description;
  final List<PickedMedia> media;

  FeedbackDraft copyWith({
    String? name,
    String? email,
    String? contact,
    String? title,
    String? category,
    String? description,
    List<PickedMedia>? media,
  }) {
    return FeedbackDraft(
      name: name ?? this.name,
      email: email ?? this.email,
      contact: contact ?? this.contact,
      title: title ?? this.title,
      category: category ?? this.category,
      description: description ?? this.description,
      media: media ?? this.media,
    );
  }

  @override
  List<Object?> get props => [
    name,
    email,
    contact,
    title,
    category,
    description,
    media,
  ];
}
