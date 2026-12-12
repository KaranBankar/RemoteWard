import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../data/services/csv_export_service.dart';
import '../bloc/export_bloc.dart';
import '../bloc/export_event.dart';
import '../bloc/export_state.dart';

class ExportSheet extends StatelessWidget {
  const ExportSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return BlocBuilder<ExportBloc, ExportState>(
      builder: (context, state) {
        final working = state.status == ExportStatus.working;
        final success = state.status == ExportStatus.success;
        final empty = state.entryCount == 0 && state.status != ExportStatus.working;
        final label = switch (state.status) {
          ExportStatus.working => 'Working…',
          ExportStatus.success => 'Done',
          _ when empty => 'Nothing to export',
          _ => 'Authenticate and export',
        };

        return Padding(
          padding: EdgeInsets.fromLTRB(
            24,
            12,
            24,
            20 + MediaQuery.viewPaddingOf(context).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.line,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Text(
                success ? 'CSV saved' : 'Export feedback',
                style: text.headlineMedium?.copyWith(fontSize: 26),
              ),
              const SizedBox(height: 8),
              Text(
                success
                    ? 'The file is in scoped storage on this device.'
                    : 'Fingerprint, face, or the device passcode is required before the file is written.',
                style: text.bodyMedium,
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.paper,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      empty ? 'No entries yet' : '${state.entryCount} saved ${state.entryCount == 1 ? 'entry' : 'entries'}',
                      style: text.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Columns: ${CsvExportService.headers.join(', ')}.',
                      style: text.bodyMedium,
                    ),
                    if (state.detail != null && state.status != ExportStatus.idle) ...[
                      const SizedBox(height: 12),
                      Text(
                        state.detail!,
                        style: text.bodyLarge?.copyWith(
                          color: state.status == ExportStatus.failure
                              ? AppColors.danger
                              : AppColors.ink,
                          fontSize: 14,
                        ),
                      ),
                    ],
                    if (state.location != null) ...[
                      const SizedBox(height: 8),
                      SelectableText(
                        state.location!,
                        style: text.bodyMedium?.copyWith(fontSize: 12),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 20),
              if (success)
                PrimaryButton(
                  label: 'Close',
                  onPressed: () => Navigator.of(context).pop(),
                )
              else
                PrimaryButton(
                  label: label,
                  busy: working,
                  onPressed: empty
                      ? null
                      : () => context.read<ExportBloc>().add(const ExportConfirmed()),
                ),
            ],
          ),
        );
      },
    );
  }
}
