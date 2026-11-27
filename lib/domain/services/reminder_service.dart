import 'package:vaddi_pro/domain/models/ledger_models.dart';

enum ReminderUrgency { overdue, dueSoon, upcoming }

class DueReminder {
  const DueReminder({
    required this.entry,
    required this.dueDate,
    required this.daysRemaining,
    required this.urgency,
  });

  final LedgerEntry entry;
  final DateTime dueDate;
  final int daysRemaining;
  final ReminderUrgency urgency;
}

/// Computes upcoming and overdue payment reminders from active ledger entries.
class ReminderService {
  const ReminderService();

  List<DueReminder> buildReminders({
    required List<LedgerEntry> entries,
    DateTime? now,
    int dueSoonThresholdDays = 7,
  }) {
    final reference = now ?? DateTime.now();
    final today = DateTime.utc(reference.year, reference.month, reference.day);
    final reminders = <DueReminder>[];

    for (final entry in entries) {
      if (entry.status == LedgerStatus.settled) continue;
      final expected = entry.expectedSettlementDate;
      if (expected == null) continue;

      final dueUtc = DateTime.utc(expected.year, expected.month, expected.day);
      final diffDays = dueUtc.difference(today).inDays;

      final ReminderUrgency urgency;
      if (diffDays < 0) {
        urgency = ReminderUrgency.overdue;
      } else if (diffDays <= dueSoonThresholdDays) {
        urgency = ReminderUrgency.dueSoon;
      } else {
        urgency = ReminderUrgency.upcoming;
      }

      reminders.add(
        DueReminder(
          entry: entry,
          dueDate: expected,
          daysRemaining: diffDays,
          urgency: urgency,
        ),
      );
    }

    reminders.sort((a, b) => a.daysRemaining.compareTo(b.daysRemaining));
    return reminders;
  }
}
