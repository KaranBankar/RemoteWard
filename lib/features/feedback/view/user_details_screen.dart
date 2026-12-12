import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/flow_scaffold.dart';
import '../../../core/widgets/primary_button.dart';
import '../bloc/feedback_bloc.dart';
import '../bloc/feedback_event.dart';

class UserDetailsScreen extends StatefulWidget {
  const UserDetailsScreen({super.key});

  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  late final TextEditingController _name;
  late final TextEditingController _email;
  late final TextEditingController _contact;

  @override
  void initState() {
    super.initState();
    final draft = context.read<FeedbackBloc>().state.draft;
    _name = TextEditingController(text: draft.name);
    _email = TextEditingController(text: draft.email);
    _contact = TextEditingController(text: draft.contact);
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _contact.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<FeedbackBloc>().state;
    final text = Theme.of(context).textTheme;
    return FlowScaffold(
      stepIndex: 0,
      kicker: '01  ·  Person',
      title: 'Who is sharing this?',
      subtitle: 'The person in front of you. Not the Google account on this phone.',
      footer: PrimaryButton(
        label: 'Continue',
        onPressed: () {
          context.read<FeedbackBloc>().add(
            DetailsContinued(
              name: _name.text,
              email: _email.text,
              contact: _contact.text,
            ),
          );
        },
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (state.countReady)
            Container(
              margin: const EdgeInsets.only(bottom: 18),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.moss.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(99),
              ),
              child: Text(
                '${state.savedCount} saved on this device',
                style: text.labelLarge?.copyWith(fontSize: 12),
              ),
            ),
          AppTextField(
            controller: _name,
            label: 'Full name',
            hint: 'Ada Lovelace',
            error: state.errors['name'],
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _email,
            label: 'Email',
            hint: 'ada@example.com',
            error: state.errors['email'],
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _contact,
            label: 'Contact',
            hint: 'Phone or WhatsApp',
            error: state.errors['contact'],
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.done,
          ),
        ],
      ),
    );
  }
}
