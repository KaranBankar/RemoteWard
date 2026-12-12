import 'package:equatable/equatable.dart';

sealed class ExportEvent extends Equatable {
  const ExportEvent();

  @override
  List<Object?> get props => const [];
}

final class ExportSheetOpened extends ExportEvent {
  const ExportSheetOpened();
}

final class ExportConfirmed extends ExportEvent {
  const ExportConfirmed();
}
