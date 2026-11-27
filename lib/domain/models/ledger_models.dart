import 'package:decimal/decimal.dart';
import 'package:vaddi_pro/domain/models/interest_models.dart';

/// Direction of a ledger transaction from the user's perspective.
enum LedgerDirection {
  /// Money given / lent to a customer (receivable).
  given,

  /// Money taken / borrowed from a customer (payable).
  taken,
}

/// Lifecycle status of a ledger entry.
enum LedgerStatus {
  active,
  settled,
}

/// Customer / contact in the Money Ledger.
class Customer {
  const Customer({
    required this.id,
    required this.name,
    required this.phone,
    this.address = '',
    this.notes = '',
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String name;
  final String phone;
  final String address;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  Customer copyWith({
    String? name,
    String? phone,
    String? address,
    String? notes,
    DateTime? updatedAt,
  }) {
    return Customer(
      id: id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      notes: notes ?? this.notes,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'phone': phone,
        'address': address,
        'notes': notes,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
        id: json['id'] as String,
        name: json['name'] as String,
        phone: (json['phone'] as String?) ?? '',
        address: (json['address'] as String?) ?? '',
        notes: (json['notes'] as String?) ?? '',
        createdAt: DateTime.parse(json['createdAt'] as String),
        updatedAt: DateTime.parse(json['updatedAt'] as String),
      );
}

/// A lending or borrowing record tied to a [Customer].
class LedgerEntry {
  const LedgerEntry({
    required this.id,
    required this.customerId,
    required this.direction,
    required this.principalAmount,
    required this.rate,
    required this.rateUnit,
    required this.interestType,
    this.compoundingFrequency = CompoundingFrequency.yearly,
    required this.startDate,
    this.expectedSettlementDate,
    this.bookName = 'Personal',
    this.notes = '',
    this.status = LedgerStatus.active,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String customerId;
  final LedgerDirection direction;
  final Decimal principalAmount;
  final Decimal rate;
  final RateUnit rateUnit;
  final InterestType interestType;
  final CompoundingFrequency compoundingFrequency;
  final DateTime startDate;
  final DateTime? expectedSettlementDate;
  final String bookName;
  final String notes;
  final LedgerStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  LedgerEntry copyWith({
    String? customerId,
    LedgerDirection? direction,
    Decimal? principalAmount,
    Decimal? rate,
    RateUnit? rateUnit,
    InterestType? interestType,
    CompoundingFrequency? compoundingFrequency,
    DateTime? startDate,
    DateTime? expectedSettlementDate,
    String? bookName,
    String? notes,
    LedgerStatus? status,
    DateTime? updatedAt,
  }) {
    return LedgerEntry(
      id: id,
      customerId: customerId ?? this.customerId,
      direction: direction ?? this.direction,
      principalAmount: principalAmount ?? this.principalAmount,
      rate: rate ?? this.rate,
      rateUnit: rateUnit ?? this.rateUnit,
      interestType: interestType ?? this.interestType,
      compoundingFrequency: compoundingFrequency ?? this.compoundingFrequency,
      startDate: startDate ?? this.startDate,
      expectedSettlementDate:
          expectedSettlementDate ?? this.expectedSettlementDate,
      bookName: bookName ?? this.bookName,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'customerId': customerId,
        'direction': direction.name,
        'principalAmount': principalAmount.toString(),
        'rate': rate.toString(),
        'rateUnit': rateUnit.name,
        'interestType': interestType.name,
        'compoundingFrequency': compoundingFrequency.name,
        'startDate': startDate.toIso8601String(),
        'expectedSettlementDate': expectedSettlementDate?.toIso8601String(),
        'bookName': bookName,
        'notes': notes,
        'status': status.name,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory LedgerEntry.fromJson(Map<String, dynamic> json) => LedgerEntry(
        id: json['id'] as String,
        customerId: json['customerId'] as String,
        direction: LedgerDirection.values.byName(json['direction'] as String),
        principalAmount: Decimal.parse(json['principalAmount'] as String),
        rate: Decimal.parse(json['rate'] as String),
        rateUnit: RateUnit.values.byName(json['rateUnit'] as String),
        interestType: InterestType.values.byName(json['interestType'] as String),
        compoundingFrequency: CompoundingFrequency.values.byName(
          (json['compoundingFrequency'] as String?) ??
              CompoundingFrequency.yearly.name,
        ),
        startDate: DateTime.parse(json['startDate'] as String),
        expectedSettlementDate: json['expectedSettlementDate'] != null
            ? DateTime.parse(json['expectedSettlementDate'] as String)
            : null,
        bookName: (json['bookName'] as String?) ?? 'Personal',
        notes: (json['notes'] as String?) ?? '',
        status: LedgerStatus.values.byName(json['status'] as String),
        createdAt: DateTime.parse(json['createdAt'] as String),
        updatedAt: DateTime.parse(json['updatedAt'] as String),
      );
}

/// A saved standalone calculation from the Interest Calculator.
class SavedCalculation {
  const SavedCalculation({
    required this.id,
    required this.title,
    required this.principal,
    required this.rate,
    required this.rateUnit,
    required this.interestType,
    required this.compoundingFrequency,
    required this.startDate,
    required this.endDate,
    required this.interestAmount,
    required this.totalPayable,
    required this.createdAt,
  });

  final String id;
  final String title;
  final Decimal principal;
  final Decimal rate;
  final RateUnit rateUnit;
  final InterestType interestType;
  final CompoundingFrequency compoundingFrequency;
  final DateTime startDate;
  final DateTime endDate;
  final Decimal interestAmount;
  final Decimal totalPayable;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'principal': principal.toString(),
        'rate': rate.toString(),
        'rateUnit': rateUnit.name,
        'interestType': interestType.name,
        'compoundingFrequency': compoundingFrequency.name,
        'startDate': startDate.toIso8601String(),
        'endDate': endDate.toIso8601String(),
        'interestAmount': interestAmount.toString(),
        'totalPayable': totalPayable.toString(),
        'createdAt': createdAt.toIso8601String(),
      };

  factory SavedCalculation.fromJson(Map<String, dynamic> json) =>
      SavedCalculation(
        id: json['id'] as String,
        title: json['title'] as String,
        principal: Decimal.parse(json['principal'] as String),
        rate: Decimal.parse(json['rate'] as String),
        rateUnit: RateUnit.values.byName(json['rateUnit'] as String),
        interestType: InterestType.values.byName(json['interestType'] as String),
        compoundingFrequency: CompoundingFrequency.values.byName(
          (json['compoundingFrequency'] as String?) ??
              CompoundingFrequency.yearly.name,
        ),
        startDate: DateTime.parse(json['startDate'] as String),
        endDate: DateTime.parse(json['endDate'] as String),
        interestAmount: Decimal.parse(json['interestAmount'] as String),
        totalPayable: Decimal.parse(json['totalPayable'] as String),
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}
