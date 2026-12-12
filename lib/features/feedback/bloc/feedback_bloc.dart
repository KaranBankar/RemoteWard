import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/validation/feedback_validators.dart';
import '../../../data/models/device_owner.dart';
import '../../../data/models/feedback_draft.dart';
import '../../../data/models/feedback_entry.dart';
import '../../../data/services/database_service.dart';
import '../../../data/services/device_info_service.dart';
import '../../../data/services/media_storage_service.dart';
import 'feedback_event.dart';
import 'feedback_state.dart';

class FeedbackBloc extends Bloc<FeedbackEvent, FeedbackState> {
  FeedbackBloc({
    required this._database,
    required this._media,
    required this._devices,
    required this._owner,
  }) : super(const FeedbackState()) {
    on<FeedbackOpened>(_onOpened);
    on<DetailsContinued>(_onDetails);
    on<BugContinued>(_onBug);
    on<StepBackRequested>(_onBack);
    on<MediaAdded>(_onMediaAdded);
    on<MediaRemoved>(_onMediaRemoved);
    on<SubmitRequested>(_onSubmit);
    on<AnotherEntryRequested>(_onAnother);
    on<RedirectTicked>(_onTick);
  }

  final DatabaseService _database;
  final MediaStorageService _media;
  final DeviceInfoService _devices;
  final DeviceOwner _owner;
  Timer? _timer;

  Future<void> _onOpened(FeedbackOpened event, Emitter<FeedbackState> emit) async {
    try {
      final count = await _database.count();
      if (isClosed) return;
      emit(state.copyWith(savedCount: count, countReady: true));
    } catch (_) {
      if (isClosed) return;
      emit(
        state.copyWith(
          countReady: true,
          message: 'Could not open saved feedback on this device.',
          messageId: state.messageId + 1,
        ),
      );
    }
  }

  void _onDetails(DetailsContinued event, Emitter<FeedbackState> emit) {
    final draft = state.draft.copyWith(
      name: event.name.trim(),
      email: event.email.trim(),
      contact: event.contact.trim(),
    );
    final errors = FeedbackValidators.details(
      name: draft.name,
      email: draft.email,
      contact: draft.contact,
    );
    if (errors.isNotEmpty) {
      emit(state.copyWith(draft: draft, errors: errors));
      return;
    }
    emit(
      state.copyWith(
        draft: draft,
        errors: const {},
        step: FeedbackStep.bug,
      ),
    );
  }

  void _onBug(BugContinued event, Emitter<FeedbackState> emit) {
    final draft = state.draft.copyWith(
      title: event.title.trim(),
      category: event.category.trim(),
      description: event.description.trim(),
    );
    final errors = FeedbackValidators.bug(
      title: draft.title,
      category: draft.category,
      description: draft.description,
    );
    if (errors.isNotEmpty) {
      emit(state.copyWith(draft: draft, errors: errors));
      return;
    }
    emit(
      state.copyWith(
        draft: draft,
        errors: const {},
        step: FeedbackStep.media,
      ),
    );
  }

  void _onBack(StepBackRequested event, Emitter<FeedbackState> emit) {
    final previous = switch (state.step) {
      FeedbackStep.bug => FeedbackStep.details,
      FeedbackStep.media => FeedbackStep.bug,
      FeedbackStep.details || FeedbackStep.thanks => null,
    };
    if (previous == null) return;
    emit(state.copyWith(step: previous, errors: const {}));
  }

  void _onMediaAdded(MediaAdded event, Emitter<FeedbackState> emit) {
    if (state.submitting || event.items.isEmpty) return;
    final known = state.draft.media.map((item) => item.path).toSet();
    final incoming = event.items.where((item) => known.add(item.path)).toList();
    if (incoming.isEmpty) return;
    emit(
      state.copyWith(
        draft: state.draft.copyWith(media: [...state.draft.media, ...incoming]),
      ),
    );
  }

  void _onMediaRemoved(MediaRemoved event, Emitter<FeedbackState> emit) {
    if (state.submitting) return;
    emit(
      state.copyWith(
        draft: state.draft.copyWith(
          media: state.draft.media.where((item) => item.id != event.id).toList(),
        ),
      ),
    );
  }

  Future<void> _onSubmit(SubmitRequested event, Emitter<FeedbackState> emit) async {
    if (state.submitting || state.step != FeedbackStep.media) return;
    emit(state.copyWith(submitting: true, clearMessage: true));
    try {
      final links = <String>[];
      for (final item in state.draft.media) {
        final uri = await _media.saveMedia(
          sourcePath: item.path,
          isVideo: item.isVideo,
        );
        links.add(uri);
      }
      final device = await _devices.describe();
      if (isClosed) return;
      await _database.insert(
        FeedbackEntry(
          id: 0,
          ownerUid: _owner.uid,
          ownerName: _owner.name,
          ownerEmail: _owner.email,
          userName: state.draft.name,
          userEmail: state.draft.email,
          userContact: state.draft.contact,
          bugTitle: state.draft.title,
          bugCategory: state.draft.category,
          description: state.draft.description,
          deviceInfo: device,
          mediaLinks: links,
          createdAt: DateTime.now(),
        ),
      );
      if (isClosed) return;
      emit(
        state.copyWith(
          submitting: false,
          step: FeedbackStep.thanks,
          secondsLeft: AppConstants.thankYouRedirectSeconds,
          savedCount: state.savedCount + 1,
          clearMessage: true,
        ),
      );
      _armRedirect();
    } on StorageException catch (error) {
      _say(emit, error.message, submitting: false);
    } catch (_) {
      _say(
        emit,
        'Could not save this feedback. Check storage and try again.',
        submitting: false,
      );
    }
  }

  void _onAnother(AnotherEntryRequested event, Emitter<FeedbackState> emit) {
    _reset(emit, state.savedCount);
  }

  void _onTick(RedirectTicked event, Emitter<FeedbackState> emit) {
    if (state.step != FeedbackStep.thanks) return;
    final next = state.secondsLeft - 1;
    if (next <= 0) {
      _reset(emit, state.savedCount);
      return;
    }
    emit(state.copyWith(secondsLeft: next));
  }

  void _armRedirect() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!isClosed) add(const RedirectTicked());
    });
  }

  void _reset(Emitter<FeedbackState> emit, int count) {
    _timer?.cancel();
    emit(
      FeedbackState(
        draft: const FeedbackDraft(),
        savedCount: count,
        countReady: true,
      ),
    );
  }

  void _say(
    Emitter<FeedbackState> emit,
    String message, {
    bool? submitting,
  }) {
    if (isClosed) return;
    emit(
      state.copyWith(
        submitting: submitting,
        message: message,
        messageId: state.messageId + 1,
      ),
    );
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
