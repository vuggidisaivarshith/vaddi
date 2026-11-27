import 'package:decimal/decimal.dart';
import '../models/interest_models.dart';

/// Decimal-safe financial calculation service for Vaddi Pro.
///
/// All monetary math uses [Decimal] with 12-digit intermediate precision and
/// half-up rounding to 2 decimal places (paise) on final outputs to avoid
/// IEEE-754 floating-point drift.
class InterestCalculatorService {
  const InterestCalculatorService();

  static const int _intermediateScale = 12;
  static final Decimal _hundred = Decimal.fromInt(100);
  static final Decimal _twelve = Decimal.fromInt(12);
  static final Decimal _thirty = Decimal.fromInt(30);

  /// Computes the calendar breakdown ([years], [months], [days]) and exact
  /// [totalDays] between [startDate] and [endDate] using UTC date-only values
  /// to prevent daylight-saving-time hour shifts.
  DateBreakdown calculateDateBreakdown(DateTime startDate, DateTime endDate) {
    final start = DateTime.utc(startDate.year, startDate.month, startDate.day);
    final end = DateTime.utc(endDate.year, endDate.month, endDate.day);

    if (end.isBefore(start)) {
      throw ArgumentError('endDate cannot be before startDate.');
    }

    final totalDays = end.difference(start).inDays;

    var years = end.year - start.year;
    var months = end.month - start.month;
    var days = end.day - start.day;

    if (days < 0) {
      // Days in the month immediately preceding end.month.
      final daysInPrevMonth = DateTime.utc(end.year, end.month, 0).day;
      days += daysInPrevMonth;
      months -= 1;
    }

    if (months < 0) {
      months += 12;
      years -= 1;
    }

    return DateBreakdown(
      years: years,
      months: months,
      days: days,
      totalDays: totalDays,
    );
  }

  /// Calculates interest and total payable for the given [input].
  ///
  /// Throws [ArgumentError] if [input.principal] or [input.rate] is negative,
  /// or if [input.endDate] is before [input.startDate].
  InterestCalculationResult calculate(InterestCalculationInput input) {
    if (input.principal < Decimal.zero) {
      throw ArgumentError('Principal cannot be negative.');
    }
    if (input.rate < Decimal.zero) {
      throw ArgumentError('Interest rate cannot be negative.');
    }

    final breakdown = calculateDateBreakdown(input.startDate, input.endDate);
    final (monthlyRate, annualRate) = _normalizeRates(input.rate, input.rateUnit);

    if (input.principal == Decimal.zero ||
        input.rate == Decimal.zero ||
        breakdown.totalDays == 0) {
      final roundedPrincipal = input.principal.round(scale: 2);
      return InterestCalculationResult(
        principal: roundedPrincipal,
        interestAmount: Decimal.zero.round(scale: 2),
        totalPayable: roundedPrincipal,
        effectiveMonthlyRatePercent: monthlyRate.round(scale: 4),
        effectiveAnnualRatePercent: annualRate.round(scale: 4),
        dateBreakdown: breakdown,
      );
    }

    final Decimal rawInterest;
    switch (input.interestType) {
      case InterestType.villageVaddi:
        rawInterest = _calculateVillageVaddi(
          principal: input.principal,
          monthlyRatePercent: monthlyRate,
          breakdown: breakdown,
        );
      case InterestType.simple:
        rawInterest = _calculateSimpleInterest(
          principal: input.principal,
          annualRatePercent: annualRate,
          breakdown: breakdown,
          convention: input.dayCountConvention,
        );
      case InterestType.compound:
        rawInterest = _calculateCompoundInterest(
          principal: input.principal,
          monthlyRatePercent: monthlyRate,
          annualRatePercent: annualRate,
          breakdown: breakdown,
          frequency: input.compoundingFrequency,
        );
    }

    final roundedPrincipal = input.principal.round(scale: 2);
    final roundedInterest = rawInterest.round(scale: 2);
    final totalPayable = (roundedPrincipal + roundedInterest).round(scale: 2);

    return InterestCalculationResult(
      principal: roundedPrincipal,
      interestAmount: roundedInterest,
      totalPayable: totalPayable,
      effectiveMonthlyRatePercent: monthlyRate.round(scale: 4),
      effectiveAnnualRatePercent: annualRate.round(scale: 4),
      dateBreakdown: breakdown,
    );
  }

  (Decimal monthly, Decimal annual) _normalizeRates(
    Decimal rate,
    RateUnit unit,
  ) {
    switch (unit) {
      case RateUnit.per100PerMonth:
      case RateUnit.monthlyPercentage:
        return (rate, rate * _twelve);
      case RateUnit.annualPercentage:
        final monthly = (rate / _twelve).toDecimal(
          scaleOnInfinitePrecision: _intermediateScale,
        );
        return (monthly, rate);
    }
  }

  Decimal _calculateVillageVaddi({
    required Decimal principal,
    required Decimal monthlyRatePercent,
    required DateBreakdown breakdown,
  }) {
    final fullMonths = Decimal.fromInt(breakdown.years * 12 + breakdown.months);
    final fractionalMonth = (Decimal.fromInt(breakdown.days) / _thirty)
        .toDecimal(scaleOnInfinitePrecision: _intermediateScale);
    final totalMonths = fullMonths + fractionalMonth;

    return ((principal * monthlyRatePercent * totalMonths) / _hundred)
        .toDecimal(scaleOnInfinitePrecision: _intermediateScale);
  }

  Decimal _calculateSimpleInterest({
    required Decimal principal,
    required Decimal annualRatePercent,
    required DateBreakdown breakdown,
    required DayCountConvention convention,
  }) {
    final int dayCount;
    final int yearBasis;

    switch (convention) {
      case DayCountConvention.actual365:
        dayCount = breakdown.totalDays;
        yearBasis = 365;
      case DayCountConvention.actual360:
        dayCount = breakdown.totalDays;
        yearBasis = 360;
      case DayCountConvention.thirty360:
        dayCount =
            breakdown.years * 360 + breakdown.months * 30 + breakdown.days;
        yearBasis = 360;
    }

    final denominator = Decimal.fromInt(100 * yearBasis);
    return ((principal * annualRatePercent * Decimal.fromInt(dayCount)) /
            denominator)
        .toDecimal(scaleOnInfinitePrecision: _intermediateScale);
  }

  Decimal _calculateCompoundInterest({
    required Decimal principal,
    required Decimal monthlyRatePercent,
    required Decimal annualRatePercent,
    required DateBreakdown breakdown,
    required CompoundingFrequency frequency,
  }) {
    final periodsPerYear = frequency.periodsPerYear;
    final monthsPerPeriod = 12 ~/ periodsPerYear;
    final totalFullMonths = breakdown.years * 12 + breakdown.months;

    final fullPeriods = totalFullMonths ~/ monthsPerPeriod;
    final remainingMonths = totalFullMonths % monthsPerPeriod;

    final periodRate = (annualRatePercent /
            Decimal.fromInt(100 * periodsPerYear))
        .toDecimal(scaleOnInfinitePrecision: _intermediateScale);

    final compoundedAmount =
        principal * _powDecimal(Decimal.one + periodRate, fullPeriods);

    // Apply simple interest on any remaining partial period (months + days).
    final remainingTotalMonths = Decimal.fromInt(remainingMonths) +
        (Decimal.fromInt(breakdown.days) / _thirty)
            .toDecimal(scaleOnInfinitePrecision: _intermediateScale);

    final remainingInterest = remainingTotalMonths > Decimal.zero
        ? ((compoundedAmount * monthlyRatePercent * remainingTotalMonths) /
                _hundred)
            .toDecimal(scaleOnInfinitePrecision: _intermediateScale)
        : Decimal.zero;

    return (compoundedAmount + remainingInterest) - principal;
  }

  Decimal _powDecimal(Decimal base, int exponent) {
    if (exponent == 0) return Decimal.one;
    var result = Decimal.one;
    var current = base;
    var exp = exponent;

    while (exp > 0) {
      if (exp.isOdd) {
        result = result * current;
      }
      exp >>= 1;
      if (exp > 0) {
        current = current * current;
      }
    }
    return result;
  }
}
