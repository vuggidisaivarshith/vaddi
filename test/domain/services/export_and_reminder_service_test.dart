import 'package:decimal/decimal.dart';
import 'package:test/test.dart';
import 'package:vaddi_pro/data/repositories/ledger_repository.dart';
import 'package:vaddi_pro/domain/models/interest_models.dart';
import 'package:vaddi_pro/domain/models/ledger_models.dart';
import 'package:vaddi_pro/domain/services/export_service.dart';
import 'package:vaddi_pro/domain/services/reminder_service.dart';

void main() {
  group('ExportService', () {
    const service = ExportService();

    test('generates CSV and JSON backup round-trip accurately', () async {
      final now = DateTime(2026, 1, 1);
      final customer = Customer(
        id: 'c1',
        name: 'Sita, Devi',
        phone: '9999999999',
        createdAt: now,
        updatedAt: now,
      );
      final entry = LedgerEntry(
        id: 'e1',
        customerId: 'c1',
        direction: LedgerDirection.given,
        principalAmount: Decimal.parse('50000'),
        rate: Decimal.parse('2'),
        rateUnit: RateUnit.per100PerMonth,
        interestType: InterestType.villageVaddi,
        startDate: DateTime(2025, 1, 1),
        expectedSettlementDate: DateTime(2026, 1, 5),
        createdAt: now,
        updatedAt: now,
      );

      final csv = service.generateLedgerCsv(
        customers: [customer],
        entries: [entry],
        payments: const [],
        asOfDate: now,
      );
      expect(csv, contains('"Sita, Devi"'));
      expect(csv, contains('50000'));

      final pdfBytes = await service.generateLedgerPdf(
        customers: [customer],
        entries: [entry],
        payments: const [],
        asOfDate: now,
      );
      expect(pdfBytes, isNotEmpty);

      final noteBytes = await service.generatePromissoryNotePdf(
        lenderName: 'Lender',
        borrowerName: 'Sita',
        principalAmount: '50000',
        interestTerms: '2% per month',
        agreementDate: now,
        repaymentTerms: 'Within 12 months',
      );
      expect(noteBytes, isNotEmpty);

      final snapshot = LedgerDataSnapshot(
        customers: [customer],
        entries: [entry],
        payments: const [],
        auditLogs: const [],
        savedCalculations: const [],
      );
      final jsonStr = service.exportBackupJson(snapshot);
      final restored = service.parseBackupJson(jsonStr);
      expect(restored.customers.first.name, 'Sita, Devi');
      expect(restored.entries.first.principalAmount, Decimal.parse('50000'));
    });
  });

  group('ReminderService', () {
    const reminderService = ReminderService();

    test('classifies overdue and dueSoon reminders accurately', () {
      final now = DateTime(2026, 2, 10);
      final overdueEntry = LedgerEntry(
        id: 'e1',
        customerId: 'c1',
        direction: LedgerDirection.given,
        principalAmount: Decimal.parse('10000'),
        rate: Decimal.parse('2'),
        rateUnit: RateUnit.per100PerMonth,
        interestType: InterestType.villageVaddi,
        startDate: DateTime(2026, 1, 1),
        expectedSettlementDate: DateTime(2026, 2, 8),
        createdAt: now,
        updatedAt: now,
      );
      final dueSoonEntry = LedgerEntry(
        id: 'e2',
        customerId: 'c1',
        direction: LedgerDirection.taken,
        principalAmount: Decimal.parse('5000'),
        rate: Decimal.parse('1'),
        rateUnit: RateUnit.per100PerMonth,
        interestType: InterestType.villageVaddi,
        startDate: DateTime(2026, 1, 1),
        expectedSettlementDate: DateTime(2026, 2, 15),
        createdAt: now,
        updatedAt: now,
      );

      final reminders = reminderService.buildReminders(
        entries: [dueSoonEntry, overdueEntry],
        now: now,
      );

      expect(reminders.length, 2);
      expect(reminders.first.urgency, ReminderUrgency.overdue);
      expect(reminders.first.daysRemaining, -2);
      expect(reminders.last.urgency, ReminderUrgency.dueSoon);
      expect(reminders.last.daysRemaining, 5);
    });
  });
}
