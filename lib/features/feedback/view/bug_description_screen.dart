import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/flow_scaffold.dart';
import '../../../core/widgets/primary_button.dart';
import '../bloc/feedback_bloc.dart';
import '../bloc/feedback_event.dart';

class BugDescriptionScreen extends StatefulWidget {
  const BugDescriptionScreen({super.key});

  @override
  State<BugDescriptionScreen> createState() => _BugDescriptionScreenState();
}

class _BugDescriptionScreenState extends State<BugDescriptionScreen> {
  late final TextEditingController _title;
  late final TextEditingController _description;
  late String _category;

  @override
  void initState() {
    super.initState();
    final draft = context.read<FeedbackBloc>().state.draft;
    _title = TextEditingController(text: draft.title);
    _description = TextEditingController(text: draft.description);
    _category = draft.category;
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final errors = context.watch<FeedbackBloc>().state.errors;
    final text = Theme.of(context).textTheme;
    return FlowScaffold(
      stepIndex: 1,
      kicker: '02  ·  Issue',
      title: 'What went wrong?',
      subtitle: 'A short title, a category, and enough detail that someone else can reproduce it.',
      onBack: () => context.read<FeedbackBloc>().add(const StepBackRequested()),
      footer: PrimaryButton(
        label: 'Continue',
        onPressed: () {
          context.read<FeedbackBloc>().add(
            BugContinued(
              title: _title.text,
              category: _category,
              description: _description.text,
            ),
          );
        },
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTextField(
            controller: _title,
            label: 'Issue title',
            hint: 'Payment screen freezes on submit',
            error: errors['title'],
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 18),
          Text('Category', style: text.labelLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final category in AppConstants.bugCategories)
                _CategoryChip(
                  label: category,
                  selected: _category == category,
                  onTap: () => setState(() => _category = category),
                ),
            ],
          ),
          if (errors['category'] != null) ...[
            const SizedBox(height: 6),
            Text(
              errors['category']!,
              style: text.bodyMedium?.copyWith(
                color: AppColors.danger,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
          const SizedBox(height: 18),
          AppTextField(
            controller: _description,
            label: 'Description',
            hint: 'What they did, what they expected, and what happened instead.',
            error: errors['description'],
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.newline,
            keyboardType: TextInputType.multiline,
            minLines: 5,
            maxLines: 8,
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.pine : AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(999),
        side: BorderSide(color: selected ? AppColors.pine : AppColors.line),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Text(
            label,
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontWeight: FontWeight.w600,
              fontSize: 13,
              color: selected ? Colors.white : AppColors.ink,
            ),
          ),
        ),
      ),
    );
  }
}
