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

/// Immutable record of a payment against a [LedgerEntry].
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
    this.notes = '',
    required this.createdAt,
  });

  final String id;
  final String ledgerEntryId;
  final Decimal amount;
  final DateTime paymentDate;
  final PaymentMethod method;
  final PaymentAllocationRule allocationRule;
  final Decimal allocatedToInterest;
  final Decimal allocatedToPrincipal;
  final String notes;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'ledgerEntryId': ledgerEntryId,
        'amount': amount.toString(),
        'paymentDate': paymentDate.toIso8601String(),
        'method': method.name,
        'allocationRule': allocationRule.name,
        'allocatedToInterest': allocatedToInterest.toString(),
        'allocatedToPrincipal': allocatedToPrincipal.toString(),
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

/// Result of allocating a payment amount between interest and principal.
class PaymentAllocation {
  const PaymentAllocation({
    required this.toInterest,
    required this.toPrincipal,
  });

  final Decimal toInterest;
  final Decimal toPrincipal;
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
    required this.asOfDate,
  });

  final Decimal originalPrincipal;
  final Decimal accruedInterest;
  final Decimal interestPaid;
  final Decimal principalPaid;
  final Decimal remainingPrincipal;
  final Decimal remainingInterest;
  final Decimal finalSettlementAmount;
  final DateTime asOfDate;
}
