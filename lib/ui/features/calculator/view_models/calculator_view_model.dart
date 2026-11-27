import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaddi_pro/domain/models/interest_models.dart';
import 'package:vaddi_pro/domain/services/interest_calculator_service.dart';

enum CalculatorError { none, invalidInput, invalidDate }

class CalculatorState {
  const CalculatorState({
    this.principalText = '100000',
    this.rateText = '2',
    this.rateUnit = RateUnit.per100PerMonth,
    this.interestType = InterestType.villageVaddi,
    this.compoundingFrequency = CompoundingFrequency.yearly,
    required this.startDate,
    required this.endDate,
    this.result,
    this.error = CalculatorError.none,
  });

  final String principalText;
  final String rateText;
  final RateUnit rateUnit;
  final InterestType interestType;
  final CompoundingFrequency compoundingFrequency;
  final DateTime startDate;
  final DateTime endDate;
  final InterestCalculationResult? result;
  final CalculatorError error;

  CalculatorState copyWith({
    String? principalText,
    String? rateText,
    RateUnit? rateUnit,
    InterestType? interestType,
    CompoundingFrequency? compoundingFrequency,
    DateTime? startDate,
    DateTime? endDate,
    InterestCalculationResult? result,
    bool clearResult = false,
    CalculatorError? error,
  }) {
    return CalculatorState(
      principalText: principalText ?? this.principalText,
      rateText: rateText ?? this.rateText,
      rateUnit: rateUnit ?? this.rateUnit,
      interestType: interestType ?? this.interestType,
      compoundingFrequency: compoundingFrequency ?? this.compoundingFrequency,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      result: clearResult ? null : (result ?? this.result),
      error: error ?? this.error,
    );
  }
}

class CalculatorNotifier extends Notifier<CalculatorState> {
  static const _service = InterestCalculatorService();

  @override
  CalculatorState build() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final oneYearAgo = DateTime(now.year - 1, now.month, now.day);

    final initial = CalculatorState(
      startDate: oneYearAgo,
      endDate: today,
    );
    return _compute(initial);
  }

  void updatePrincipal(String value) {
    state = _compute(state.copyWith(principalText: value));
  }

  void updateRate(String value) {
    state = _compute(state.copyWith(rateText: value));
  }

  void updateRateUnit(RateUnit unit) {
    state = _compute(state.copyWith(rateUnit: unit));
  }

  void updateInterestType(InterestType type) {
    state = _compute(state.copyWith(interestType: type));
  }

  void updateCompoundingFrequency(CompoundingFrequency frequency) {
    state = _compute(state.copyWith(compoundingFrequency: frequency));
  }

  void updateStartDate(DateTime date) {
    state = _compute(state.copyWith(startDate: date));
  }

  void updateEndDate(DateTime date) {
    state = _compute(state.copyWith(endDate: date));
  }

  void calculateNow() {
    state = _compute(state);
  }

  void reset() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final oneYearAgo = DateTime(now.year - 1, now.month, now.day);
    state = _compute(
      CalculatorState(
        principalText: '',
        rateText: '',
        startDate: oneYearAgo,
        endDate: today,
      ),
    );
  }

  CalculatorState _compute(CalculatorState next) {
    if (next.endDate.isBefore(next.startDate)) {
      return next.copyWith(
        clearResult: true,
        error: CalculatorError.invalidDate,
      );
    }

    final principal = Decimal.tryParse(next.principalText.trim());
    final rate = Decimal.tryParse(next.rateText.trim());

    if (principal == null ||
        rate == null ||
        principal <= Decimal.zero ||
        rate < Decimal.zero) {
      return next.copyWith(
        clearResult: true,
        error: next.principalText.trim().isEmpty && next.rateText.trim().isEmpty
            ? CalculatorError.none
            : CalculatorError.invalidInput,
      );
    }

    final result = _service.calculate(
      InterestCalculationInput(
        principal: principal,
        rate: rate,
        rateUnit: next.rateUnit,
        interestType: next.interestType,
        startDate: next.startDate,
        endDate: next.endDate,
        compoundingFrequency: next.compoundingFrequency,
      ),
    );

    return next.copyWith(
      result: result,
      error: CalculatorError.none,
    );
  }
}

final calculatorProvider =
    NotifierProvider<CalculatorNotifier, CalculatorState>(
  CalculatorNotifier.new,
);
