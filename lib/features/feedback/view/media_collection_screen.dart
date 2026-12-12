import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/flow_scaffold.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../data/models/picked_media.dart';
import '../bloc/feedback_bloc.dart';
import '../bloc/feedback_event.dart';

class MediaCollectionScreen extends StatefulWidget {
  const MediaCollectionScreen({super.key});

  @override
  State<MediaCollectionScreen> createState() => _MediaCollectionScreenState();
}

class _MediaCollectionScreenState extends State<MediaCollectionScreen> {
  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<FeedbackBloc>().state;
    final text = Theme.of(context).textTheme;
    final busy = state.submitting;
    return FlowScaffold(
      stepIndex: 2,
      kicker: '03  ·  Evidence',
      title: 'Add the proof.',
      subtitle: 'Screenshots, photos, or a short video. You can also save the note without media.',
      onBack: busy ? null : () => context.read<FeedbackBloc>().add(const StepBackRequested()),
      footer: PrimaryButton(
        label: busy ? 'Saving' : 'Save feedback',
        busy: busy,
        onPressed: () => context.read<FeedbackBloc>().add(const SubmitRequested()),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _AddTile(
                  icon: Icons.photo_library_outlined,
                  label: 'Photos',
                  onTap: busy ? null : _pickPhotos,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _AddTile(
                  icon: Icons.photo_camera_outlined,
                  label: 'Camera',
                  onTap: busy ? null : _takePhoto,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _AddTile(
                  icon: Icons.videocam_outlined,
                  label: 'Video',
                  onTap: busy ? null : _pickVideo,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          if (state.draft.media.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.line, width: 1.4),
              ),
              child: Column(
                children: [
                  const Icon(Icons.image_outlined, color: AppColors.inkSoft),
                  const SizedBox(height: 8),
                  Text(
                    'Nothing attached yet',
                    style: text.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Optional, but a picture makes the report usable.',
                    textAlign: TextAlign.center,
                    style: text.bodyMedium,
                  ),
                ],
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.draft.media.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemBuilder: (context, index) {
                final item = state.draft.media[index];
                return _MediaTile(
                  item: item,
                  onRemove: busy
                      ? null
                      : () => context.read<FeedbackBloc>().add(MediaRemoved(item.id)),
                );
              },
            ),
        ],
      ),
    );
  }

  Future<void> _pickPhotos() async {
    try {
      final files = await _picker.pickMultiImage(imageQuality: 85);
      if (!mounted || files.isEmpty) return;
      context.read<FeedbackBloc>().add(
        MediaAdded([
          for (final file in files)
            PickedMedia(id: file.path, path: file.path, isVideo: false),
        ]),
      );
    } catch (_) {
      _toast('Could not open the photo library.');
    }
  }

  Future<void> _takePhoto() async {
    try {
      final file = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );
      if (!mounted || file == null) return;
      context.read<FeedbackBloc>().add(
        MediaAdded([
          PickedMedia(id: file.path, path: file.path, isVideo: false),
        ]),
      );
    } on PlatformException catch (error) {
      final denied = error.code == 'camera_access_denied';
      _toast(
        denied
            ? 'Camera permission is needed to take a photo.'
            : 'Could not open the camera.',
      );
    } catch (_) {
      _toast('Could not open the camera.');
    }
  }

  Future<void> _pickVideo() async {
    try {
      final file = await _picker.pickVideo(source: ImageSource.gallery);
      if (!mounted || file == null) return;
      context.read<FeedbackBloc>().add(
        MediaAdded([
          PickedMedia(id: file.path, path: file.path, isVideo: true),
        ]),
      );
    } catch (_) {
      _toast('Could not open videos.');
    }
  }

  void _toast(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _AddTile extends StatelessWidget {
  const _AddTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.line),
          ),
          child: Column(
            children: [
              Icon(icon, color: onTap == null ? AppColors.inkSoft : AppColors.pine),
              const SizedBox(height: 6),
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MediaTile extends StatelessWidget {
  const _MediaTile({required this.item, required this.onRemove});

  final PickedMedia item;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (item.isVideo)
            const ColoredBox(
              color: AppColors.pineDeep,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.play_arrow_rounded, color: Colors.white, size: 32),
                  SizedBox(height: 4),
                  Text(
                    'Video',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'PlusJakartaSans',
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            )
          else
            Image.file(
              File(item.path),
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const ColoredBox(
                color: AppColors.paperDeep,
                child: Icon(Icons.broken_image_outlined),
              ),
            ),
          Positioned(
            top: 6,
            right: 6,
            child: Material(
              color: AppColors.ink.withValues(alpha: 0.72),
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onRemove,
                child: const Padding(
                  padding: EdgeInsets.all(4),
                  child: Icon(Icons.close_rounded, size: 16, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
