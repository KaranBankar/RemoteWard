import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models/device_owner.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../auth/bloc/auth_event.dart';
import '../../export/bloc/export_bloc.dart';
import '../../export/bloc/export_event.dart';
import '../../export/view/export_sheet.dart';

class OwnerHeader extends StatelessWidget {
  const OwnerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final owner = context.watch<AuthBloc>().state.owner;
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 8, 4),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'REMOTE WARD',
                  style: text.labelLarge?.copyWith(
                    color: AppColors.pine,
                    fontSize: 11,
                    letterSpacing: 1.6,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  owner?.name ?? 'Device owner',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.titleMedium,
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Export CSV',
            onPressed: () => showExportSheet(context),
            icon: const Icon(Icons.ios_share_rounded),
          ),
          PopupMenuButton<String>(
            tooltip: 'Account',
            offset: const Offset(0, 44),
            color: AppColors.card,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            onSelected: (value) async {
              if (value != 'out') return;
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (dialogContext) {
                  return AlertDialog(
                    title: const Text('Sign out?'),
                    content: const Text(
                      'Feedback already saved stays on this device. You will need the owner Google account to collect more.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(dialogContext).pop(false),
                        child: const Text('Stay'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.of(dialogContext).pop(true),
                        child: const Text('Sign out'),
                      ),
                    ],
                  );
                },
              );
              if (confirmed == true && context.mounted) {
                context.read<AuthBloc>().add(const SignOutRequested());
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem<String>(
                enabled: false,
                child: Text(
                  owner?.email.isNotEmpty == true ? owner!.email : 'Signed in',
                  style: text.bodyMedium,
                ),
              ),
              const PopupMenuItem<String>(
                value: 'out',
                child: Text('Sign out'),
              ),
            ],
            child: Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _OwnerAvatar(owner: owner),
            ),
          ),
        ],
      ),
    );
  }
}

class _OwnerAvatar extends StatelessWidget {
  const _OwnerAvatar({required this.owner});

  final DeviceOwner? owner;

  @override
  Widget build(BuildContext context) {
    final photoUrl = owner?.photoUrl?.trim();
    final hasPhoto = photoUrl != null && photoUrl.isNotEmpty;

    return CircleAvatar(
      radius: 18,
      backgroundColor: AppColors.pine,
      backgroundImage: hasPhoto ? NetworkImage(photoUrl) : null,
      onBackgroundImageError: hasPhoto ? (_, _) {} : null,
      child: hasPhoto
          ? null
          : Text(
              owner?.initial ?? 'W',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontFamily: 'PlusJakartaSans',
              ),
            ),
    );
  }
}

void showExportSheet(BuildContext context) {
  final bloc = context.read<ExportBloc>();
  bloc.add(const ExportSheetOpened());
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (_) {
      return BlocProvider.value(
        value: bloc,
        child: const ExportSheet(),
      );
    },
  );
}
