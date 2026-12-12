import 'package:flutter_test/flutter_test.dart';
import 'package:remote_ward/core/validation/feedback_validators.dart';
import 'package:remote_ward/data/models/feedback_entry.dart';
import 'package:remote_ward/data/services/csv_export_service.dart';

void main() {
  test('csv uses the required columns and escapes cells', () {
    final csv = CsvExportService().build([
      FeedbackEntry(
        id: 1,
        ownerUid: 'owner',
        ownerName: 'Ada, Owner',
        ownerEmail: 'ada@ward.dev',
        userName: 'Grace',
        userEmail: 'grace@example.com',
        userContact: '+91 99999 00000',
        bugTitle: 'Second tap',
        bugCategory: 'Interface',
        description: 'Line one\nLine "two"',
        deviceInfo: 'Google Pixel 8 · Android 15',
        mediaLinks: const ['content://a', 'content://b'],
        createdAt: DateTime(2026, 12, 11, 10, 4),
      ),
    ]);

    expect(csv, startsWith('\uFEFF'));
    expect(
      csv,
      contains(
        '"Device Owner","User Details","Bug/Issue","User Device","Description and Media Links"',
      ),
    );
    expect(csv, contains('"Ada, Owner <ada@ward.dev>"'));
    expect(csv, contains('Name: Grace; Email: grace@example.com; Contact: +91 99999 00000'));
    expect(csv, contains('Second tap (Interface)'));
    expect(csv, contains('Google Pixel 8 · Android 15 · 11 Dec 2026, 10:04'));
    expect(csv, contains('Line one\nLine ""two""'));
    expect(csv, contains('content://a | content://b'));
  });

  test('details validation requires name, email, and contact', () {
    expect(
      FeedbackValidators.details(name: 'A', email: 'nope', contact: '12'),
      {
        'name': 'Enter the person’s name.',
        'email': 'Enter a valid email.',
        'contact': 'Enter a contact number.',
      },
    );
    expect(
      FeedbackValidators.details(
        name: 'Grace Hopper',
        email: 'grace@example.com',
        contact: '98765 43210',
      ),
      isEmpty,
    );
  });

  test('bug validation requires title, category, and a real description', () {
    expect(
      FeedbackValidators.bug(title: 'No', category: '', description: 'short'),
      isNotEmpty,
    );
    expect(
      FeedbackValidators.bug(
        title: 'Second tap ignored',
        category: 'Interface',
        description: 'The button flashes and nothing is submitted.',
      ),
      isEmpty,
    );
  });
}
