import 'package:decimal/decimal.dart';

/// Supported payment channels.
enum PaymentMethod {
  cash,
  upi,
  bankTransfer,
}

/// Rule for allocating a partial payment between accrued interest and principal.
enum PaymentAllocationRule {
  /// Accrued interest is paid off first; any excess reduces principal.
  interestFirst,

  /// Principal is reduced first; any excess pays accrued interest.
  principalFirst,

  /// Payment is split proportionally between remaining interest and principal.
  proportional,
}

/// Policy for handling payments that exceed total outstanding (principal + interest).
enum OverpaymentPolicy {
  /// Reject any payment exceeding total outstanding (default safe behavior).
  reject,

  /// Accept excess beyond total outstanding as an explicit advance credit.
  allowAdvance,
}

/// Immutable record of a payment or reversal against a [LedgerEntry].
class PaymentRecord {
  const PaymentRecord({
    required this.id,
    required this.ledgerEntryId,
    required this.amount,
    required this.paymentDate,
    required this.method,
    required this.allocationRule,
    required this.allocatedToInterest,
    required this.allocatedToPrincipal,
    Decimal? advanceAmount,
    this.isReversed = false,
    this.reversesPaymentId,
    this.notes = '',
    required this.createdAt,
  }) : _advanceAmount = advanceAmount;

  final String id;
  final String ledgerEntryId;
  final Decimal amount;
  final DateTime paymentDate;
  final PaymentMethod method;
  final PaymentAllocationRule allocationRule;
  final Decimal allocatedToInterest;
  final Decimal allocatedToPrincipal;
  final Decimal? _advanceAmount;
  final bool isReversed;
  final String? reversesPaymentId;
  final String notes;
  final DateTime createdAt;

  Decimal get advanceAmount => _advanceAmount ?? Decimal.zero;

  PaymentRecord copyWith({
    bool? isReversed,
    String? notes,
  }) {
    return PaymentRecord(
      id: id,
      ledgerEntryId: ledgerEntryId,
      amount: amount,
      paymentDate: paymentDate,
      method: method,
      allocationRule: allocationRule,
      allocatedToInterest: allocatedToInterest,
      allocatedToPrincipal: allocatedToPrincipal,
      advanceAmount: _advanceAmount,
      isReversed: isReversed ?? this.isReversed,
      reversesPaymentId: reversesPaymentId,
      notes: notes ?? this.notes,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'ledgerEntryId': ledgerEntryId,
        'amount': amount.toString(),
        'paymentDate': paymentDate.toIso8601String(),
        'method': method.name,
        'allocationRule': allocationRule.name,
        'allocatedToInterest': allocatedToInterest.toString(),
        'allocatedToPrincipal': allocatedToPrincipal.toString(),
        'advanceAmount': advanceAmount.toString(),
        'isReversed': isReversed,
        'reversesPaymentId': reversesPaymentId,
        'notes': notes,
        'createdAt': createdAt.toIso8601String(),
      };

  factory PaymentRecord.fromJson(Map<String, dynamic> json) => PaymentRecord(
        id: json['id'] as String,
        ledgerEntryId: json['ledgerEntryId'] as String,
        amount: Decimal.parse(json['amount'] as String),
        paymentDate: DateTime.parse(json['paymentDate'] as String),
        method: PaymentMethod.values.byName(json['method'] as String),
        allocationRule:
            PaymentAllocationRule.values.byName(json['allocationRule'] as String),
        allocatedToInterest: Decimal.parse(json['allocatedToInterest'] as String),
        allocatedToPrincipal:
            Decimal.parse(json['allocatedToPrincipal'] as String),
        advanceAmount: json['advanceAmount'] != null
            ? Decimal.parse(json['advanceAmount'] as String)
            : Decimal.zero,
        isReversed: (json['isReversed'] as bool?) ?? false,
        reversesPaymentId: json['reversesPaymentId'] as String?,
        notes: (json['notes'] as String?) ?? '',
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}

/// Immutable audit log entry for financial traceability.
class AuditLogEntry {
  const AuditLogEntry({
    required this.id,
    required this.entityType,
    required this.entityId,
    required this.action,
    required this.summary,
    required this.timestamp,
  });

  final String id;
  final String entityType;
  final String entityId;
  final String action;
  final String summary;
  final DateTime timestamp;

  Map<String, dynamic> toJson() => {
        'id': id,
        'entityType': entityType,
        'entityId': entityId,
        'action': action,
        'summary': summary,
        'timestamp': timestamp.toIso8601String(),
      };

  factory AuditLogEntry.fromJson(Map<String, dynamic> json) => AuditLogEntry(
        id: json['id'] as String,
        entityType: json['entityType'] as String,
        entityId: json['entityId'] as String,
        action: json['action'] as String,
        summary: json['summary'] as String,
        timestamp: DateTime.parse(json['timestamp'] as String),
      );
}

/// Result of allocating a payment amount between interest, principal, and optional advance.
class PaymentAllocation {
  const PaymentAllocation({
    required this.toInterest,
    required this.toPrincipal,
    Decimal? advanceAmount,
  }) : _advanceAmount = advanceAmount;

  final Decimal toInterest;
  final Decimal toPrincipal;
  final Decimal? _advanceAmount;

  Decimal get advanceAmount => _advanceAmount ?? Decimal.zero;
}

/// Complete settlement snapshot for a [LedgerEntry] as of a given date.
class SettlementSummary {
  const SettlementSummary({
    required this.originalPrincipal,
    required this.accruedInterest,
    required this.interestPaid,
    required this.principalPaid,
    required this.remainingPrincipal,
    required this.remainingInterest,
    required this.finalSettlementAmount,
    Decimal? advanceCredit,
    required this.asOfDate,
  }) : _advanceCredit = advanceCredit;

  final Decimal originalPrincipal;
  final Decimal accruedInterest;
  final Decimal interestPaid;
  final Decimal principalPaid;
  final Decimal remainingPrincipal;
  final Decimal remainingInterest;
  final Decimal finalSettlementAmount;
  final Decimal? _advanceCredit;
  final DateTime asOfDate;

  Decimal get advanceCredit => _advanceCredit ?? Decimal.zero;
}
