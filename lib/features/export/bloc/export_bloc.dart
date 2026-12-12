import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/services/biometric_service.dart';
import '../../../data/services/csv_export_service.dart';
import '../../../data/services/database_service.dart';
import '../../../data/services/media_storage_service.dart';
import 'export_event.dart';
import 'export_state.dart';

class ExportBloc extends Bloc<ExportEvent, ExportState> {
  ExportBloc({
    required this._database,
    required this._csv,
    required this._media,
    required this._biometric,
  }) : super(const ExportState()) {
    on<ExportSheetOpened>(_onOpened);
    on<ExportConfirmed>(_onConfirmed);
  }

  final DatabaseService _database;
  final CsvExportService _csv;
  final MediaStorageService _media;
  final BiometricService _biometric;

  Future<void> _onOpened(ExportSheetOpened event, Emitter<ExportState> emit) async {
    var count = state.entryCount;
    try {
      count = await _database.count();
      if (isClosed) return;
    } catch (_) {
      emit(
        ExportState(
          status: ExportStatus.failure,
          entryCount: count,
          detail: 'Could not read saved feedback.',
        ),
      );
      return;
    }
    emit(ExportState(entryCount: count));
  }

  Future<void> _onConfirmed(ExportConfirmed event, Emitter<ExportState> emit) async {
    if (state.status == ExportStatus.working) return;
    if (state.entryCount == 0) {
      emit(
        state.copyWith(
          status: ExportStatus.failure,
          detail: 'There is no feedback to export yet.',
          clearLocation: true,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: ExportStatus.working,
        detail: 'Confirm you are the device owner.',
        clearLocation: true,
      ),
    );

    try {
      await _biometric.confirmOwner();
      if (isClosed) return;
      emit(
        state.copyWith(
          status: ExportStatus.working,
          detail: 'Writing the CSV to Downloads.',
        ),
      );
      final entries = await _database.getAll();
      if (isClosed) return;
      if (entries.isEmpty) {
        emit(
          state.copyWith(
            status: ExportStatus.failure,
            entryCount: 0,
            detail: 'There is no feedback to export yet.',
            clearLocation: true,
          ),
        );
        return;
      }
      final saved = await _media.saveCsv(_csv.build(entries));
      if (isClosed) return;
      emit(
        state.copyWith(
          status: ExportStatus.success,
          entryCount: entries.length,
          detail: saved.label,
          location: saved.reference,
        ),
      );
    } on BiometricException catch (error) {
      emit(
        state.copyWith(
          status: ExportStatus.failure,
          detail: error.message,
          clearLocation: true,
        ),
      );
    } on StorageException catch (error) {
      emit(
        state.copyWith(
          status: ExportStatus.failure,
          detail: error.message,
          clearLocation: true,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: ExportStatus.failure,
          detail: 'Could not export the CSV.',
          clearLocation: true,
        ),
      );
    }
  }
}
