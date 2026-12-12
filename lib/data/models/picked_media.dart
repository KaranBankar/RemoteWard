import 'package:equatable/equatable.dart';

class PickedMedia extends Equatable {
  const PickedMedia({
    required this.id,
    required this.path,
    required this.isVideo,
  });

  final String id;
  final String path;
  final bool isVideo;

  String get fileName {
    final normalized = path.replaceAll('\\', '/');
    final index = normalized.lastIndexOf('/');
    if (index == -1 || index == normalized.length - 1) return normalized;
    return normalized.substring(index + 1);
  }

  @override
  List<Object?> get props => [id, path, isVideo];
}
