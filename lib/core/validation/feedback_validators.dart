abstract final class FeedbackValidators {
  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static Map<String, String> details({
    required String name,
    required String email,
    required String contact,
  }) {
    final errors = <String, String>{};
    if (name.trim().length < 2) {
      errors['name'] = 'Enter the person’s name.';
    }
    if (!_email.hasMatch(email.trim())) {
      errors['email'] = 'Enter a valid email.';
    }
    final digits = contact.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 7) {
      errors['contact'] = 'Enter a contact number.';
    }
    return errors;
  }

  static Map<String, String> bug({
    required String title,
    required String category,
    required String description,
  }) {
    final errors = <String, String>{};
    if (title.trim().length < 3) {
      errors['title'] = 'Give the issue a short title.';
    }
    if (category.trim().isEmpty) {
      errors['category'] = 'Choose a category.';
    }
    if (description.trim().length < 10) {
      errors['description'] = 'Describe what happened, in a sentence or two.';
    }
    return errors;
  }
}
