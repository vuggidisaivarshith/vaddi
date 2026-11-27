import 'package:decimal/decimal.dart';
import 'package:vaddi_pro/domain/models/interest_models.dart';
import 'package:vaddi_pro/domain/models/ledger_models.dart';
import 'package:vaddi_pro/domain/models/payment_models.dart';
import 'package:vaddi_pro/domain/services/interest_calculator_service.dart';

/// Decimal-safe service for event-based historical interest accrual,
/// settlement calculations, and strict payment allocation.
///
/// ## Payment-Date Inclusion Rules
/// 1. All dates are normalized to UTC date-only (`yyyy-mm-dd`) to prevent DST shifts.
/// 2. Only active (non-reversed, non-reversal) payments with
///    `paymentDate <= asOfDate` are included in the historical timeline.
/// 3. Events are sorted chronologically by `(paymentDate, createdAt, id)`.
/// 4. Between consecutive event dates, interest accrues on the **remaining
///    principal** at that point in time, and each payment updates remaining
///    interest and remaining principal before the next accrual interval begins.
class SettlementService {
  const SettlementService({
    InterestCalculatorService calculator = const InterestCalculatorService(),
  }) : _calculator = calculator;

  final InterestCalculatorService _calculator;

  DateTime _dateOnly(DateTime d) => DateTime.utc(d.year, d.month, d.day);

  /// Computes the [SettlementSummary] for [entry] using event-based historical
  /// interest accrual up to [asOfDate].
  SettlementSummary calculateSettlement({
    required LedgerEntry entry,
    required List<PaymentRecord> payments,
    required DateTime asOfDate,
  }) {
    final startUtc = _dateOnly(entry.startDate);
    final asOfUtc = _dateOnly(asOfDate);
    final effectiveEndUtc = asOfUtc.isBefore(startUtc) ? startUtc : asOfUtc;

    // Include only active (non-reversed) positive payments on or before asOfDate.
    final activePayments = payments
        .where((p) =>
            !p.isReversed &&
            p.reversesPaymentId == null &&
            p.amount > Decimal.zero &&
            !_dateOnly(p.paymentDate).isAfter(effectiveEndUtc))
        .toList()
      ..sort((a, b) {
        final dateCmp =
            _dateOnly(a.paymentDate).compareTo(_dateOnly(b.paymentDate));
        if (dateCmp != 0) return dateCmp;
        final createdCmp = a.createdAt.compareTo(b.createdAt);
        if (createdCmp != 0) return createdCmp;
        return a.id.compareTo(b.id);
      });

    var currentPrincipal = entry.principalAmount.round(scale: 2);
    var totalAccruedInterest = Decimal.zero.round(scale: 2);
    var remainingInterest = Decimal.zero.round(scale: 2);
    var totalInterestPaid = Decimal.zero.round(scale: 2);
    var totalPrincipalPaid = Decimal.zero.round(scale: 2);
    var totalAdvanceCredit = Decimal.zero.round(scale: 2);
    var cursorDate = startUtc;

    for (final payment in activePayments) {
      final eventDate = _dateOnly(payment.paymentDate);
      final clampedEventDate =
          eventDate.isBefore(cursorDate) ? cursorDate : eventDate;

      if (clampedEventDate.isAfter(cursorDate) &&
          currentPrincipal > Decimal.zero) {
        final periodInterest = _calculator
            .calculate(
              InterestCalculationInput(
                principal: currentPrincipal,
                rate: entry.rate,
                rateUnit: entry.rateUnit,
                interestType: entry.interestType,
                startDate: cursorDate,
                endDate: clampedEventDate,
                compoundingFrequency: entry.compoundingFrequency,
              ),
            )
            .interestAmount;
        totalAccruedInterest =
            (totalAccruedInterest + periodInterest).round(scale: 2);
        remainingInterest = (remainingInterest + periodInterest).round(scale: 2);
      }

      // Apply payment allocation safely, clamping to current remaining balances.
      final intApplied = payment.allocatedToInterest <= remainingInterest
          ? payment.allocatedToInterest
          : remainingInterest;
      final prinApplied = payment.allocatedToPrincipal <= currentPrincipal
          ? payment.allocatedToPrincipal
          : currentPrincipal;
      final excessFromStored =
          (payment.amount - intApplied - prinApplied).round(scale: 2);

      remainingInterest =
          _maxZero((remainingInterest - intApplied).round(scale: 2));
      currentPrincipal =
          _maxZero((currentPrincipal - prinApplied).round(scale: 2));

      totalInterestPaid = (totalInterestPaid + intApplied).round(scale: 2);
      totalPrincipalPaid = (totalPrincipalPaid + prinApplied).round(scale: 2);
      if (excessFromStored > Decimal.zero) {
        totalAdvanceCredit =
            (totalAdvanceCredit + excessFromStored).round(scale: 2);
      }

      cursorDate = clampedEventDate;
    }

    // Accrue remaining interest from the last event date up to effectiveEndUtc.
    if (effectiveEndUtc.isAfter(cursorDate) &&
        currentPrincipal > Decimal.zero) {
      final tailInterest = _calculator
          .calculate(
            InterestCalculationInput(
              principal: currentPrincipal,
              rate: entry.rate,
              rateUnit: entry.rateUnit,
              interestType: entry.interestType,
              startDate: cursorDate,
              endDate: effectiveEndUtc,
              compoundingFrequency: entry.compoundingFrequency,
            ),
          )
          .interestAmount;
      totalAccruedInterest =
          (totalAccruedInterest + tailInterest).round(scale: 2);
      remainingInterest = (remainingInterest + tailInterest).round(scale: 2);
    }

    final finalSettlement =
        (currentPrincipal + remainingInterest).round(scale: 2);

    return SettlementSummary(
      originalPrincipal: entry.principalAmount.round(scale: 2),
      accruedInterest: totalAccruedInterest,
      interestPaid: totalInterestPaid,
      principalPaid: totalPrincipalPaid,
      remainingPrincipal: currentPrincipal,
      remainingInterest: remainingInterest,
      finalSettlementAmount: finalSettlement,
      advanceCredit: totalAdvanceCredit,
      asOfDate: effectiveEndUtc,
    );
  }

  /// Allocates [paymentAmount] against [remainingInterest] and
  /// [remainingPrincipal] according to [rule] and [overpaymentPolicy].
  ///
  /// Guarantees:
  /// - `toInterest <= remainingInterest`
  /// - `toPrincipal <= remainingPrincipal`
  /// - `toInterest + toPrincipal + advanceAmount == paymentAmount`
  /// - Throws [ArgumentError] when `paymentAmount > remainingInterest + remainingPrincipal`
  ///   and [overpaymentPolicy] is [OverpaymentPolicy.reject] (default).
  PaymentAllocation allocatePayment({
    required Decimal paymentAmount,
    required Decimal remainingInterest,
    required Decimal remainingPrincipal,
    required PaymentAllocationRule rule,
    OverpaymentPolicy overpaymentPolicy = OverpaymentPolicy.reject,
  }) {
    if (paymentAmount <= Decimal.zero) {
      throw ArgumentError('Payment amount must be positive.');
    }

    final amount = paymentAmount.round(scale: 2);
    final remInt = _maxZero(remainingInterest.round(scale: 2));
    final remPrin = _maxZero(remainingPrincipal.round(scale: 2));
    final totalDue = (remInt + remPrin).round(scale: 2);

    if (amount > totalDue && overpaymentPolicy == OverpaymentPolicy.reject) {
      throw ArgumentError(
        'Payment amount ($amount) exceeds total outstanding ($totalDue).',
      );
    }

    final applicableAmount = amount <= totalDue ? amount : totalDue;
    final advance = (amount - applicableAmount).round(scale: 2);

    switch (rule) {
      case PaymentAllocationRule.interestFirst:
        final toInterest =
            applicableAmount <= remInt ? applicableAmount : remInt;
        final rawPrincipal = (applicableAmount - toInterest).round(scale: 2);
        final toPrincipal = rawPrincipal <= remPrin ? rawPrincipal : remPrin;
        return PaymentAllocation(
          toInterest: toInterest,
          toPrincipal: toPrincipal,
          advanceAmount: advance,
        );

      case PaymentAllocationRule.principalFirst:
        final toPrincipal =
            applicableAmount <= remPrin ? applicableAmount : remPrin;
        final rawInterest = (applicableAmount - toPrincipal).round(scale: 2);
        final toInterest = rawInterest <= remInt ? rawInterest : remInt;
        return PaymentAllocation(
          toInterest: toInterest,
          toPrincipal: toPrincipal,
          advanceAmount: advance,
        );

      case PaymentAllocationRule.proportional:
        if (totalDue == Decimal.zero) {
          return PaymentAllocation(
            toInterest: Decimal.zero.round(scale: 2),
            toPrincipal: Decimal.zero.round(scale: 2),
            advanceAmount: advance,
          );
        }
        final interestShare = ((applicableAmount * remInt) / totalDue)
            .toDecimal(scaleOnInfinitePrecision: 12)
            .round(scale: 2);
        final toInterest =
            interestShare <= remInt ? interestShare : remInt;
        final rawPrincipal = (applicableAmount - toInterest).round(scale: 2);
        final toPrincipal = rawPrincipal <= remPrin ? rawPrincipal : remPrin;
        return PaymentAllocation(
          toInterest: toInterest,
          toPrincipal: toPrincipal,
          advanceAmount: advance,
        );
    }
  }

  Decimal _maxZero(Decimal value) =>
      value < Decimal.zero ? Decimal.zero.round(scale: 2) : value;
}
