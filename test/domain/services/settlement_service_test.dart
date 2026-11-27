import 'package:decimal/decimal.dart';
import 'package:test/test.dart';
import 'package:vaddi_pro/domain/models/interest_models.dart';
import 'package:vaddi_pro/domain/models/ledger_models.dart';
import 'package:vaddi_pro/domain/models/payment_models.dart';
import 'package:vaddi_pro/domain/services/settlement_service.dart';

void main() {
  group('SettlementService', () {
    const service = SettlementService();

    LedgerEntry sampleEntry() => LedgerEntry(
          id: 'entry-1',
          customerId: 'cust-1',
          direction: LedgerDirection.given,
          principalAmount: Decimal.parse('100000'),
          rate: Decimal.parse('2'),
          rateUnit: RateUnit.per100PerMonth,
          interestType: InterestType.villageVaddi,
          startDate: DateTime(2025, 1, 1),
          createdAt: DateTime(2025, 1, 1),
          updatedAt: DateTime(2025, 1, 1),
        );

    group('allocatePayment', () {
      test('interestFirst pays accrued interest before principal', () {
        final allocation = service.allocatePayment(
          paymentAmount: Decimal.parse('30000'),
          remainingInterest: Decimal.parse('24000'),
          remainingPrincipal: Decimal.parse('100000'),
          rule: PaymentAllocationRule.interestFirst,
        );

        expect(allocation.toInterest, Decimal.parse('24000.00'));
        expect(allocation.toPrincipal, Decimal.parse('6000.00'));
      });

      test('principalFirst pays principal before accrued interest', () {
        final allocation = service.allocatePayment(
          paymentAmount: Decimal.parse('30000'),
          remainingInterest: Decimal.parse('24000'),
          remainingPrincipal: Decimal.parse('100000'),
          rule: PaymentAllocationRule.principalFirst,
        );

        expect(allocation.toPrincipal, Decimal.parse('30000.00'));
        expect(allocation.toInterest, Decimal.parse('0.00'));
      });

      test('proportional splits payment accurately and preserves sum', () {
        final allocation = service.allocatePayment(
          paymentAmount: Decimal.parse('10000'),
          remainingInterest: Decimal.parse('20000'),
          remainingPrincipal: Decimal.parse('80000'),
          rule: PaymentAllocationRule.proportional,
        );

        // 20k / 100k = 20% to interest -> 2000.00, 8000.00 to principal
        expect(allocation.toInterest, Decimal.parse('2000.00'));
        expect(allocation.toPrincipal, Decimal.parse('8000.00'));
        expect(
          allocation.toInterest + allocation.toPrincipal,
          Decimal.parse('10000.00'),
        );
      });

      test('throws ArgumentError on non-positive payment', () {
        expect(
          () => service.allocatePayment(
            paymentAmount: Decimal.zero,
            remainingInterest: Decimal.parse('100'),
            remainingPrincipal: Decimal.parse('1000'),
            rule: PaymentAllocationRule.interestFirst,
          ),
          throwsArgumentError,
        );
      });
    });

    group('calculateSettlement', () {
      test('computes remaining principal, interest, and final settlement', () {
        final entry = sampleEntry();
        final payments = [
          PaymentRecord(
            id: 'pay-1',
            ledgerEntryId: entry.id,
            amount: Decimal.parse('30000'),
            paymentDate: DateTime(2026, 1, 1),
            method: PaymentMethod.upi,
            allocationRule: PaymentAllocationRule.interestFirst,
            allocatedToInterest: Decimal.parse('24000'),
            allocatedToPrincipal: Decimal.parse('6000'),
            createdAt: DateTime(2026, 1, 1),
          ),
        ];

        final summary = service.calculateSettlement(
          entry: entry,
          payments: payments,
          asOfDate: DateTime(2026, 1, 1),
        );

        expect(summary.originalPrincipal, Decimal.parse('100000.00'));
        expect(summary.accruedInterest, Decimal.parse('24000.00'));
        expect(summary.interestPaid, Decimal.parse('24000.00'));
        expect(summary.principalPaid, Decimal.parse('6000.00'));
        expect(summary.remainingPrincipal, Decimal.parse('94000.00'));
        expect(summary.remainingInterest, Decimal.parse('0.00'));
        expect(summary.finalSettlementAmount, Decimal.parse('94000.00'));
      });
    });
  });
}
