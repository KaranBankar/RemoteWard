import 'package:equatable/equatable.dart';

enum ExportStatus { idle, working, success, failure }

class ExportState extends Equatable {
  const ExportState({
    this.status = ExportStatus.idle,
    this.entryCount = 0,
    this.detail,
    this.location,
  });

  final ExportStatus status;
  final int entryCount;
  final String? detail;
  final String? location;

  ExportState copyWith({
    ExportStatus? status,
    int? entryCount,
    String? detail,
    String? location,
    bool clearLocation = false,
  }) {
    return ExportState(
      status: status ?? this.status,
      entryCount: entryCount ?? this.entryCount,
      detail: detail,
      location: clearLocation ? null : (location ?? this.location),
    );
  }

  @override
  List<Object?> get props => [status, entryCount, detail, location];
}
