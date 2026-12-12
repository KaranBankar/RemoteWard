import 'package:equatable/equatable.dart';

class DeviceOwner extends Equatable {
  const DeviceOwner({
    required this.uid,
    required this.name,
    required this.email,
    this.photoUrl,
  });

  final String uid;
  final String name;
  final String email;
  final String? photoUrl;

  String get initial {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return 'W';
    return trimmed[0].toUpperCase();
  }

  @override
  List<Object?> get props => [uid, name, email, photoUrl];
}
