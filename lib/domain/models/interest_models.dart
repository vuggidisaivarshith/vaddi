import 'package:decimal/decimal.dart';

/// Supported interest calculation methods.
enum InterestType {
  /// Indian Village Vaddi: ₹ per ₹100 per month using calendar months + 30-day fractional days.
  villageVaddi,

  /// Standard Simple Interest using the selected day-count convention.
  simple,

  /// Compound Interest with configurable compounding frequency.
  compound,
}

/// Units in which the user can specify the interest rate.
enum RateUnit {
  /// Rupees per ₹100 per month (e.g., 2 = ₹2 per ₹100/month = 24% p.a.).
  per100PerMonth,

  /// Percentage per month (e.g., 2 = 2% per month = 24% p.a.).
  monthlyPercentage,

  /// Annual percentage rate (e.g., 12 = 12% per annum = 1% per month).
  annualPercentage,
}

/// Compounding frequency for [InterestType.compound].
enum CompoundingFrequency {
  monthly(12),
  quarterly(4),
  halfYearly(2),
  yearly(1);

  const CompoundingFrequency(this.periodsPerYear);

  /// Number of compounding periods in a standard 12-month year.
  final int periodsPerYear;
}

/// Day-count convention for [InterestType.simple].
enum DayCountConvention {
  actual365,
  actual360,
  thirty360,
}

/// Calendar duration breakdown between two dates.
class DateBreakdown {
  const DateBreakdown({
    required this.years,
    required this.months,
    required this.days,
    required this.totalDays,
  });

  final int years;
  final int months;
  final int days;
  final int totalDays;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DateBreakdown &&
          runtimeType == other.runtimeType &&
          years == other.years &&
          months == other.months &&
          days == other.days &&
          totalDays == other.totalDays;

  @override
  int get hashCode => Object.hash(years, months, days, totalDays);

  @override
  String toString() => '${years}y ${months}m ${days}d ($totalDays days)';
}

/// Immutable input parameters for an interest calculation.
class InterestCalculationInput {
  const InterestCalculationInput({
    required this.principal,
    required this.rate,
    required this.rateUnit,
    required this.interestType,
    required this.startDate,
    required this.endDate,
    this.compoundingFrequency = CompoundingFrequency.yearly,
    this.dayCountConvention = DayCountConvention.actual365,
  });

  final Decimal principal;
  final Decimal rate;
  final RateUnit rateUnit;
  final InterestType interestType;
  final DateTime startDate;
  final DateTime endDate;
  final CompoundingFrequency compoundingFrequency;
  final DayCountConvention dayCountConvention;
}

/// Immutable output of an interest calculation, rounded to 2 decimal places (paise).
class InterestCalculationResult {
  const InterestCalculationResult({
    required this.principal,
    required this.interestAmount,
    required this.totalPayable,
    required this.effectiveMonthlyRatePercent,
    required this.effectiveAnnualRatePercent,
    required this.dateBreakdown,
  });

  final Decimal principal;
  final Decimal interestAmount;
  final Decimal totalPayable;
  final Decimal effectiveMonthlyRatePercent;
  final Decimal effectiveAnnualRatePercent;
  final DateBreakdown dateBreakdown;
}
