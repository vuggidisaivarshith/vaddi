import 'package:decimal/decimal.dart';
import 'package:vaddi_pro/domain/models/interest_models.dart';
import 'package:vaddi_pro/domain/models/ledger_models.dart';
import 'package:vaddi_pro/domain/models/payment_models.dart';
import 'package:vaddi_pro/domain/services/interest_calculator_service.dart';

/// Decimal-safe service for settlement calculations and payment allocation.
class SettlementService {
  const SettlementService({
    InterestCalculatorService calculator = const InterestCalculatorService(),
  }) : _calculator = calculator;

  final InterestCalculatorService _calculator;

  /// Computes the [SettlementSummary] for [entry] given its [payments]
  /// as of [asOfDate].
  SettlementSummary calculateSettlement({
    required LedgerEntry entry,
    required List<PaymentRecord> payments,
    required DateTime asOfDate,
  }) {
    final effectiveEndDate =
        asOfDate.isBefore(entry.startDate) ? entry.startDate : asOfDate;

    final interestResult = _calculator.calculate(
      InterestCalculationInput(
        principal: entry.principalAmount,
        rate: entry.rate,
        rateUnit: entry.rateUnit,
        interestType: entry.interestType,
        startDate: entry.startDate,
        endDate: effectiveEndDate,
        compoundingFrequency: entry.compoundingFrequency,
      ),
    );

    var interestPaid = Decimal.zero;
    var principalPaid = Decimal.zero;
    for (final p in payments) {
      interestPaid += p.allocatedToInterest;
      principalPaid += p.allocatedToPrincipal;
    }

    final remainingPrincipal = _maxZero(
      (entry.principalAmount - principalPaid).round(scale: 2),
    );
    final remainingInterest = _maxZero(
      (interestResult.interestAmount - interestPaid).round(scale: 2),
    );
    final finalSettlement =
        (remainingPrincipal + remainingInterest).round(scale: 2);

    return SettlementSummary(
      originalPrincipal: entry.principalAmount.round(scale: 2),
      accruedInterest: interestResult.interestAmount,
      interestPaid: interestPaid.round(scale: 2),
      principalPaid: principalPaid.round(scale: 2),
      remainingPrincipal: remainingPrincipal,
      remainingInterest: remainingInterest,
      finalSettlementAmount: finalSettlement,
      asOfDate: effectiveEndDate,
    );
  }

  /// Allocates [paymentAmount] against [remainingInterest] and
  /// [remainingPrincipal] according to [rule].
  ///
  /// Guarantees `toInterest + toPrincipal == paymentAmount` (rounded to 2
  /// decimal places). Any overpayment beyond total outstanding is applied
  /// to principal after clearing interest.
  PaymentAllocation allocatePayment({
    required Decimal paymentAmount,
    required Decimal remainingInterest,
    required Decimal remainingPrincipal,
    required PaymentAllocationRule rule,
  }) {
    if (paymentAmount <= Decimal.zero) {
      throw ArgumentError('Payment amount must be positive.');
    }

    final amount = paymentAmount.round(scale: 2);
    final remInt = _maxZero(remainingInterest.round(scale: 2));
    final remPrin = _maxZero(remainingPrincipal.round(scale: 2));

    switch (rule) {
      case PaymentAllocationRule.interestFirst:
        final toInterest = amount <= remInt ? amount : remInt;
        final toPrincipal = (amount - toInterest).round(scale: 2);
        return PaymentAllocation(
          toInterest: toInterest,
          toPrincipal: toPrincipal,
        );

      case PaymentAllocationRule.principalFirst:
        final toPrincipal = amount <= remPrin ? amount : remPrin;
        final toInterest = (amount - toPrincipal).round(scale: 2);
        return PaymentAllocation(
          toInterest: toInterest,
          toPrincipal: toPrincipal,
        );

      case PaymentAllocationRule.proportional:
        final totalDue = remInt + remPrin;
        if (totalDue == Decimal.zero) {
          return PaymentAllocation(
            toInterest: Decimal.zero.round(scale: 2),
            toPrincipal: amount,
          );
        }
        final cappedAmount = amount <= totalDue ? amount : totalDue;
        final interestShare = ((cappedAmount * remInt) / totalDue)
            .toDecimal(scaleOnInfinitePrecision: 12)
            .round(scale: 2);
        final toInterest =
            interestShare <= remInt ? interestShare : remInt;
        final toPrincipal = (amount - toInterest).round(scale: 2);
        return PaymentAllocation(
          toInterest: toInterest,
          toPrincipal: toPrincipal,
        );
    }
  }

  Decimal _maxZero(Decimal value) =>
      value < Decimal.zero ? Decimal.zero.round(scale: 2) : value;
}
