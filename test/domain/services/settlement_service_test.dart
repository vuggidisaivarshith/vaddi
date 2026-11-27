import 'package:decimal/decimal.dart';
import 'package:test/test.dart';
import 'package:vaddi_pro/domain/models/interest_models.dart';
import 'package:vaddi_pro/domain/models/ledger_models.dart';
import 'package:vaddi_pro/domain/models/payment_models.dart';
import 'package:vaddi_pro/domain/services/settlement_service.dart';

void main() {
  group('SettlementService', () {
    const service = SettlementService();

    LedgerEntry sampleEntry({DateTime? startDate}) => LedgerEntry(
          id: 'entry-1',
          customerId: 'cust-1',
          direction: LedgerDirection.given,
          principalAmount: Decimal.parse('100000'),
          rate: Decimal.parse('2'),
          rateUnit: RateUnit.per100PerMonth,
          interestType: InterestType.villageVaddi,
          startDate: startDate ?? DateTime(2025, 1, 1),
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
        expect(allocation.advanceAmount, Decimal.zero);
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
        expect(allocation.advanceAmount, Decimal.zero);
      });

      test('proportional splits payment accurately and preserves sum', () {
        final allocation = service.allocatePayment(
          paymentAmount: Decimal.parse('10000'),
          remainingInterest: Decimal.parse('20000'),
          remainingPrincipal: Decimal.parse('80000'),
          rule: PaymentAllocationRule.proportional,
        );

        expect(allocation.toInterest, Decimal.parse('2000.00'));
        expect(allocation.toPrincipal, Decimal.parse('8000.00'));
        expect(
          allocation.toInterest + allocation.toPrincipal + allocation.advanceAmount,
          Decimal.parse('10000.00'),
        );
      });

      test('rejects overpayment by default', () {
        expect(
          () => service.allocatePayment(
            paymentAmount: Decimal.parse('125000'),
            remainingInterest: Decimal.parse('24000'),
            remainingPrincipal: Decimal.parse('100000'),
            rule: PaymentAllocationRule.interestFirst,
          ),
          throwsArgumentError,
        );
      });

      test('allowAdvance caps principal & interest and tracks advanceAmount', () {
        final allocation = service.allocatePayment(
          paymentAmount: Decimal.parse('130000'),
          remainingInterest: Decimal.parse('24000'),
          remainingPrincipal: Decimal.parse('100000'),
          rule: PaymentAllocationRule.interestFirst,
          overpaymentPolicy: OverpaymentPolicy.allowAdvance,
        );

        expect(allocation.toInterest, Decimal.parse('24000.00'));
        expect(allocation.toPrincipal, Decimal.parse('100000.00'));
        expect(allocation.advanceAmount, Decimal.parse('6000.00'));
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

    group('event-based historical accrual', () {
      test('accrues interest on reduced principal after mid-term payment', () {
        final entry = sampleEntry(startDate: DateTime(2025, 1, 1));
        // On 2025-07-01 (6 months): interest = 100000 * 2% * 6 = 12000.
        // Borrower pays 62000 (12000 interest + 50000 principal), leaving 50000 principal.
        // From 2025-07-01 to 2026-01-01 (6 months): interest on 50000 = 50000 * 2% * 6 = 6000.
        final payments = [
          PaymentRecord(
            id: 'pay-1',
            ledgerEntryId: entry.id,
            amount: Decimal.parse('62000'),
            paymentDate: DateTime(2025, 7, 1),
            method: PaymentMethod.upi,
            allocationRule: PaymentAllocationRule.interestFirst,
            allocatedToInterest: Decimal.parse('12000'),
            allocatedToPrincipal: Decimal.parse('50000'),
            createdAt: DateTime(2025, 7, 1),
          ),
        ];

        final summary = service.calculateSettlement(
          entry: entry,
          payments: payments,
          asOfDate: DateTime(2026, 1, 1),
        );

        expect(summary.accruedInterest, Decimal.parse('18000.00'));
        expect(summary.interestPaid, Decimal.parse('12000.00'));
        expect(summary.principalPaid, Decimal.parse('50000.00'));
        expect(summary.remainingPrincipal, Decimal.parse('50000.00'));
        expect(summary.remainingInterest, Decimal.parse('6000.00'));
        expect(summary.finalSettlementAmount, Decimal.parse('56000.00'));
      });

      test('excludes reversed payments from historical accrual', () {
        final entry = sampleEntry(startDate: DateTime(2025, 1, 1));
        final reversedPayment = PaymentRecord(
          id: 'pay-rev',
          ledgerEntryId: entry.id,
          amount: Decimal.parse('62000'),
          paymentDate: DateTime(2025, 7, 1),
          method: PaymentMethod.cash,
          allocationRule: PaymentAllocationRule.interestFirst,
          allocatedToInterest: Decimal.parse('12000'),
          allocatedToPrincipal: Decimal.parse('50000'),
          isReversed: true,
          createdAt: DateTime(2025, 7, 1),
        );

        final summary = service.calculateSettlement(
          entry: entry,
          payments: [reversedPayment],
          asOfDate: DateTime(2026, 1, 1),
        );

        expect(summary.accruedInterest, Decimal.parse('24000.00'));
        expect(summary.remainingPrincipal, Decimal.parse('100000.00'));
        expect(summary.finalSettlementAmount, Decimal.parse('124000.00'));
      });

      test('ignores future-dated payments when calculating as of earlier date', () {
        final entry = sampleEntry(startDate: DateTime(2025, 1, 1));
        final futurePayment = PaymentRecord(
          id: 'pay-fut',
          ledgerEntryId: entry.id,
          amount: Decimal.parse('30000'),
          paymentDate: DateTime(2026, 6, 1),
          method: PaymentMethod.bankTransfer,
          allocationRule: PaymentAllocationRule.interestFirst,
          allocatedToInterest: Decimal.parse('24000'),
          allocatedToPrincipal: Decimal.parse('6000'),
          createdAt: DateTime(2026, 6, 1),
        );

        final summary = service.calculateSettlement(
          entry: entry,
          payments: [futurePayment],
          asOfDate: DateTime(2026, 1, 1),
        );

        expect(summary.remainingPrincipal, Decimal.parse('100000.00'));
        expect(summary.remainingInterest, Decimal.parse('24000.00'));
        expect(summary.finalSettlementAmount, Decimal.parse('124000.00'));
      });
    });
  });
}
