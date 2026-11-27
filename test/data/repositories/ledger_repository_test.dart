import 'package:decimal/decimal.dart';
import 'package:test/test.dart';
import 'package:vaddi_pro/data/repositories/ledger_repository.dart';
import 'package:vaddi_pro/data/services/key_value_store.dart';
import 'package:vaddi_pro/domain/models/interest_models.dart';
import 'package:vaddi_pro/domain/models/ledger_models.dart';
import 'package:vaddi_pro/domain/models/payment_models.dart';
import 'package:vaddi_pro/domain/services/settlement_service.dart';

void main() {
  group('LedgerRepository', () {
    late InMemoryKeyValueStore store;
    late LedgerRepository repo;
    const settlement = SettlementService();

    setUp(() {
      store = InMemoryKeyValueStore();
      repo = LedgerRepository(store: store);
    });

    test('persists and reloads customers, entries, payments, and audit logs',
        () async {
      final now = DateTime(2026, 1, 1);
      final customer = Customer(
        id: 'cust-1',
        name: 'Ramesh',
        phone: '9876543210',
        createdAt: now,
        updatedAt: now,
      );
      final entry = LedgerEntry(
        id: 'entry-1',
        customerId: customer.id,
        direction: LedgerDirection.given,
        principalAmount: Decimal.parse('10000'),
        rate: Decimal.parse('2'),
        rateUnit: RateUnit.per100PerMonth,
        interestType: InterestType.villageVaddi,
        startDate: DateTime(2025, 1, 1),
        createdAt: now,
        updatedAt: now,
      );

      final summaryBefore = settlement.calculateSettlement(
        entry: entry,
        payments: const [],
        asOfDate: now,
      );
      expect(summaryBefore.finalSettlementAmount, Decimal.parse('12400.00'));

      final allocation = settlement.allocatePayment(
        paymentAmount: summaryBefore.finalSettlementAmount,
        remainingInterest: summaryBefore.remainingInterest,
        remainingPrincipal: summaryBefore.remainingPrincipal,
        rule: PaymentAllocationRule.interestFirst,
      );

      final payment = PaymentRecord(
        id: 'pay-1',
        ledgerEntryId: entry.id,
        amount: summaryBefore.finalSettlementAmount,
        paymentDate: now,
        method: PaymentMethod.upi,
        allocationRule: PaymentAllocationRule.interestFirst,
        allocatedToInterest: allocation.toInterest,
        allocatedToPrincipal: allocation.toPrincipal,
        createdAt: now,
      );

      final settledEntry = entry.copyWith(
        status: LedgerStatus.settled,
        updatedAt: now,
      );

      final audit = AuditLogEntry(
        id: 'audit-1',
        entityType: 'payment',
        entityId: payment.id,
        action: 'settled',
        summary: 'Settled in full',
        timestamp: now,
      );

      await repo.saveCustomers([customer]);
      await repo.saveEntries([settledEntry]);
      await repo.savePayments([payment]);
      await repo.saveAuditLogs([audit]);

      final reloaded = await LedgerRepository(store: store).loadAll();
      expect(reloaded.customers.length, 1);
      expect(reloaded.customers.first.name, 'Ramesh');
      expect(reloaded.entries.first.status, LedgerStatus.settled);
      expect(reloaded.payments.first.allocatedToInterest, Decimal.parse('2400.00'));
      expect(reloaded.payments.first.allocatedToPrincipal, Decimal.parse('10000.00'));
      expect(reloaded.auditLogs.first.action, 'settled');
    });
  });
}
