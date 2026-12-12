import 'package:equatable/equatable.dart';

class FeedbackEntry extends Equatable {
  const FeedbackEntry({
    required this.id,
    required this.ownerUid,
    required this.ownerName,
    required this.ownerEmail,
    required this.userName,
    required this.userEmail,
    required this.userContact,
    required this.bugTitle,
    required this.bugCategory,
    required this.description,
    required this.deviceInfo,
    required this.mediaLinks,
    required this.createdAt,
  });

  final int id;
  final String ownerUid;
  final String ownerName;
  final String ownerEmail;
  final String userName;
  final String userEmail;
  final String userContact;
  final String bugTitle;
  final String bugCategory;
  final String description;
  final String deviceInfo;
  final List<String> mediaLinks;
  final DateTime createdAt;

  @override
  List<Object?> get props => [
    id,
    ownerUid,
    ownerName,
    ownerEmail,
    userName,
    userEmail,
    userContact,
    bugTitle,
    bugCategory,
    description,
    deviceInfo,
    mediaLinks,
    createdAt,
  ];
}
