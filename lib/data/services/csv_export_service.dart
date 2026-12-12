import '../models/feedback_entry.dart';

class CsvExportService {
  static const headers = [
    'Device Owner',
    'User Details',
    'Bug/Issue',
    'User Device',
    'Description and Media Links',
  ];

  String build(List<FeedbackEntry> entries) {
    final buffer = StringBuffer('\uFEFF');
    buffer.writeln(_row(headers));
    for (final entry in entries) {
      final owner = entry.ownerEmail.isEmpty
          ? entry.ownerName
          : '${entry.ownerName} <${entry.ownerEmail}>';
      final user =
          'Name: ${entry.userName}; Email: ${entry.userEmail}; Contact: ${entry.userContact}';
      final issue = entry.bugCategory.isEmpty
          ? entry.bugTitle
          : '${entry.bugTitle} (${entry.bugCategory})';
      final device = '${entry.deviceInfo} · ${_stamp(entry.createdAt)}';
      final media = entry.mediaLinks.isEmpty
          ? entry.description
          : '${entry.description}\nMedia: ${entry.mediaLinks.join(' | ')}';
      buffer.writeln(_row([owner, user, issue, device, media]));
    }
    return buffer.toString();
  }

  String _row(List<String> cells) => cells.map(_escape).join(',');

  String _escape(String value) {
    final escaped = value.replaceAll('"', '""');
    return '"$escaped"';
  }

  String _stamp(DateTime time) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '${time.day} ${months[time.month - 1]} ${time.year}, $hour:$minute';
  }
}
