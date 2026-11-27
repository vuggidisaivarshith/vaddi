import 'package:decimal/decimal.dart';
import 'package:test/test.dart';
import 'package:vaddi_pro/domain/models/interest_models.dart';
import 'package:vaddi_pro/domain/services/interest_calculator_service.dart';

void main() {
  group('InterestCalculatorService', () {
    const service = InterestCalculatorService();

    group('calculateDateBreakdown', () {
      test('handles exact years and months', () {
        final breakdown = service.calculateDateBreakdown(
          DateTime(2025, 1, 15),
          DateTime(2026, 4, 15),
        );
        expect(breakdown.years, 1);
        expect(breakdown.months, 3);
        expect(breakdown.days, 0);
        expect(breakdown.totalDays, 455);
      });

      test('handles leap year February accurately', () {
        final breakdown = service.calculateDateBreakdown(
          DateTime(2024, 2, 28),
          DateTime(2024, 3, 1),
        );
        expect(breakdown.years, 0);
        expect(breakdown.months, 0);
        expect(breakdown.days, 2);
        expect(breakdown.totalDays, 2);
      });

      test('throws ArgumentError when endDate is before startDate', () {
        expect(
          () => service.calculateDateBreakdown(
            DateTime(2026, 5, 10),
            DateTime(2026, 5, 9),
          ),
          throwsArgumentError,
        );
      });
    });

    group('Village Vaddi', () {
      test('calculates ₹100,000 at ₹2 per ₹100/month for 1 year', () {
        final result = service.calculate(
          InterestCalculationInput(
            principal: Decimal.parse('100000'),
            rate: Decimal.parse('2'),
            rateUnit: RateUnit.per100PerMonth,
            interestType: InterestType.villageVaddi,
            startDate: DateTime(2025, 1, 1),
            endDate: DateTime(2026, 1, 1),
          ),
        );

        expect(result.interestAmount, Decimal.parse('24000.00'));
        expect(result.totalPayable, Decimal.parse('124000.00'));
        expect(result.effectiveMonthlyRatePercent, Decimal.parse('2'));
        expect(result.effectiveAnnualRatePercent, Decimal.parse('24'));
      });

      test('calculates ₹10,000 at ₹1.50 per ₹100/month for 1m 15d', () {
        final result = service.calculate(
          InterestCalculationInput(
            principal: Decimal.parse('10000'),
            rate: Decimal.parse('1.5'),
            rateUnit: RateUnit.per100PerMonth,
            interestType: InterestType.villageVaddi,
            startDate: DateTime(2026, 1, 1),
            endDate: DateTime(2026, 2, 16),
          ),
        );

        // 1 month + 15/30 month = 1.5 months -> 10000 * 1.5% * 1.5 = 225.00
        expect(result.interestAmount, Decimal.parse('225.00'));
        expect(result.totalPayable, Decimal.parse('10225.00'));
      });
    });

    group('Simple Interest', () {
      test('calculates actual/365 for 73 days at 10% p.a. on ₹50,000', () {
        final result = service.calculate(
          InterestCalculationInput(
            principal: Decimal.parse('50000'),
            rate: Decimal.parse('10'),
            rateUnit: RateUnit.annualPercentage,
            interestType: InterestType.simple,
            startDate: DateTime(2025, 1, 1),
            endDate: DateTime(2025, 3, 15), // 31 + 28 + 14 = 73 days
            dayCountConvention: DayCountConvention.actual365,
          ),
        );

        // 50000 * 10% * (73 / 365) = 1000.00
        expect(result.dateBreakdown.totalDays, 73);
        expect(result.interestAmount, Decimal.parse('1000.00'));
        expect(result.totalPayable, Decimal.parse('51000.00'));
      });
    });

    group('Compound Interest', () {
      test('calculates annual compounding for 2 years at 10% p.a.', () {
        final result = service.calculate(
          InterestCalculationInput(
            principal: Decimal.parse('10000'),
            rate: Decimal.parse('10'),
            rateUnit: RateUnit.annualPercentage,
            interestType: InterestType.compound,
            startDate: DateTime(2024, 1, 1),
            endDate: DateTime(2026, 1, 1),
            compoundingFrequency: CompoundingFrequency.yearly,
          ),
        );

        // 10000 * (1.1)^2 - 10000 = 2100.00
        expect(result.interestAmount, Decimal.parse('2100.00'));
        expect(result.totalPayable, Decimal.parse('12100.00'));
      });

      test('calculates monthly compounding for 2 months at ₹2/₹100/month', () {
        final result = service.calculate(
          InterestCalculationInput(
            principal: Decimal.parse('10000'),
            rate: Decimal.parse('2'),
            rateUnit: RateUnit.per100PerMonth,
            interestType: InterestType.compound,
            startDate: DateTime(2026, 1, 1),
            endDate: DateTime(2026, 3, 1),
            compoundingFrequency: CompoundingFrequency.monthly,
          ),
        );

        // 10000 * (1.02)^2 - 10000 = 404.00
        expect(result.interestAmount, Decimal.parse('404.00'));
        expect(result.totalPayable, Decimal.parse('10404.00'));
      });
    });

    group('Validation & Edge Cases', () {
      test('returns zero interest when principal is zero', () {
        final result = service.calculate(
          InterestCalculationInput(
            principal: Decimal.zero,
            rate: Decimal.parse('2'),
            rateUnit: RateUnit.per100PerMonth,
            interestType: InterestType.villageVaddi,
            startDate: DateTime(2026, 1, 1),
            endDate: DateTime(2026, 2, 1),
          ),
        );
        expect(result.interestAmount, Decimal.zero);
        expect(result.totalPayable, Decimal.zero);
      });

      test('throws ArgumentError on negative principal', () {
        expect(
          () => service.calculate(
            InterestCalculationInput(
              principal: Decimal.parse('-100'),
              rate: Decimal.parse('2'),
              rateUnit: RateUnit.per100PerMonth,
              interestType: InterestType.villageVaddi,
              startDate: DateTime(2026, 1, 1),
              endDate: DateTime(2026, 2, 1),
            ),
          ),
          throwsArgumentError,
        );
      });
    });
  });
}
