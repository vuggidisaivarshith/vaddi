import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:vaddi_pro/data/repositories/ledger_repository.dart';
import 'package:vaddi_pro/data/services/local_storage_service.dart';
import 'package:vaddi_pro/domain/models/interest_models.dart';
import 'package:vaddi_pro/domain/models/ledger_models.dart';
import 'package:vaddi_pro/domain/models/payment_models.dart';
import 'package:vaddi_pro/domain/services/settlement_service.dart';

class LedgerState {
  const LedgerState({
    this.customers = const [],
    this.entries = const [],
    this.payments = const [],
    this.auditLogs = const [],
    this.savedCalculations = const [],
    this.isLoading = true,
  });

  final List<Customer> customers;
  final List<LedgerEntry> entries;
  final List<PaymentRecord> payments;
  final List<AuditLogEntry> auditLogs;
  final List<SavedCalculation> savedCalculations;
  final bool isLoading;

  LedgerState copyWith({
    List<Customer>? customers,
    List<LedgerEntry>? entries,
    List<PaymentRecord>? payments,
    List<AuditLogEntry>? auditLogs,
    List<SavedCalculation>? savedCalculations,
    bool? isLoading,
  }) {
    return LedgerState(
      customers: customers ?? this.customers,
      entries: entries ?? this.entries,
      payments: payments ?? this.payments,
      auditLogs: auditLogs ?? this.auditLogs,
      savedCalculations: savedCalculations ?? this.savedCalculations,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class DashboardTotals {
  const DashboardTotals({
    required this.lentOutstanding,
    required this.borrowedOutstanding,
    required this.interestReceivable,
    required this.interestPayable,
  });

  final Decimal lentOutstanding;
  final Decimal borrowedOutstanding;
  final Decimal interestReceivable;
  final Decimal interestPayable;
}

final ledgerRepositoryProvider = Provider<LedgerRepository>(
  (ref) => LedgerRepository(store: SharedPreferencesStore()),
);

class LedgerNotifier extends Notifier<LedgerState> {
  static const _uuid = Uuid();
  static const _settlementService = SettlementService();

  LedgerRepository get _repo => ref.read(ledgerRepositoryProvider);

  @override
  LedgerState build() {
    Future.microtask(_load);
    return const LedgerState();
  }

  Future<void> _load() async {
    final snapshot = await _repo.loadAll();
    state = LedgerState(
      customers: snapshot.customers,
      entries: snapshot.entries,
      payments: snapshot.payments,
      auditLogs: snapshot.auditLogs,
      savedCalculations: snapshot.savedCalculations,
      isLoading: false,
    );
  }

  Customer? customerById(String id) {
    for (final c in state.customers) {
      if (c.id == id) return c;
    }
    return null;
  }

  List<PaymentRecord> paymentsForEntry(String entryId) {
    return state.payments
        .where((p) => p.ledgerEntryId == entryId)
        .toList()
      ..sort((a, b) => b.paymentDate.compareTo(a.paymentDate));
  }

  List<AuditLogEntry> auditLogsForEntry(String entryId) {
    final paymentIds = state.payments
        .where((p) => p.ledgerEntryId == entryId)
        .map((p) => p.id)
        .toSet();
    return state.auditLogs
        .where(
          (log) =>
              log.entityId == entryId || paymentIds.contains(log.entityId),
        )
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  SettlementSummary settlementForEntry(LedgerEntry entry, {DateTime? asOf}) {
    return _settlementService.calculateSettlement(
      entry: entry,
      payments: paymentsForEntry(entry.id),
      asOfDate: asOf ?? DateTime.now(),
    );
  }

  DashboardTotals computeDashboardTotals({DateTime? asOf}) {
    var lent = Decimal.zero;
    var borrowed = Decimal.zero;
    var receivable = Decimal.zero;
    var payable = Decimal.zero;

    for (final entry in state.entries) {
      if (entry.status == LedgerStatus.settled) continue;
      final summary = settlementForEntry(entry, asOf: asOf);
      if (entry.direction == LedgerDirection.given) {
        lent += summary.remainingPrincipal;
        receivable += summary.remainingInterest;
      } else {
        borrowed += summary.remainingPrincipal;
        payable += summary.remainingInterest;
      }
    }

    return DashboardTotals(
      lentOutstanding: lent.round(scale: 2),
      borrowedOutstanding: borrowed.round(scale: 2),
      interestReceivable: receivable.round(scale: 2),
      interestPayable: payable.round(scale: 2),
    );
  }

  Future<Customer> addCustomer({
    required String name,
    required String phone,
    String address = '',
    String notes = '',
  }) async {
    final now = DateTime.now();
    final customer = Customer(
      id: _uuid.v4(),
      name: name.trim(),
      phone: phone.trim(),
      address: address.trim(),
      notes: notes.trim(),
      createdAt: now,
      updatedAt: now,
    );
    final updated = [customer, ...state.customers];
    final logs = [
      AuditLogEntry(
        id: _uuid.v4(),
        entityType: 'customer',
        entityId: customer.id,
        action: 'created',
        summary: 'Added customer ${customer.name}',
        timestamp: now,
      ),
      ...state.auditLogs,
    ];
    state = state.copyWith(customers: updated, auditLogs: logs);
    await Future.wait([
      _repo.saveCustomers(updated),
      _repo.saveAuditLogs(logs),
    ]);
    return customer;
  }

  Future<void> updateCustomer(Customer customer) async {
    final now = DateTime.now();
    final next = customer.copyWith(updatedAt: now);
    final updated = [
      for (final c in state.customers) c.id == next.id ? next : c,
    ];
    final logs = [
      AuditLogEntry(
        id: _uuid.v4(),
        entityType: 'customer',
        entityId: next.id,
        action: 'updated',
        summary: 'Updated customer ${next.name}',
        timestamp: now,
      ),
      ...state.auditLogs,
    ];
    state = state.copyWith(customers: updated, auditLogs: logs);
    await Future.wait([
      _repo.saveCustomers(updated),
      _repo.saveAuditLogs(logs),
    ]);
  }

  Future<bool> deleteCustomer(String customerId) async {
    final hasEntries = state.entries.any((e) => e.customerId == customerId);
    if (hasEntries) return false;

    final updated =
        state.customers.where((c) => c.id != customerId).toList();
    final logs = [
      AuditLogEntry(
        id: _uuid.v4(),
        entityType: 'customer',
        entityId: customerId,
        action: 'deleted',
        summary: 'Deleted customer',
        timestamp: DateTime.now(),
      ),
      ...state.auditLogs,
    ];
    state = state.copyWith(customers: updated, auditLogs: logs);
    await Future.wait([
      _repo.saveCustomers(updated),
      _repo.saveAuditLogs(logs),
    ]);
    return true;
  }

  Future<LedgerEntry> addEntry({
    required String customerId,
    required LedgerDirection direction,
    required Decimal principalAmount,
    required Decimal rate,
    required RateUnit rateUnit,
    required InterestType interestType,
    CompoundingFrequency compoundingFrequency = CompoundingFrequency.yearly,
    required DateTime startDate,
    DateTime? expectedSettlementDate,
    String bookName = 'Personal',
    String notes = '',
  }) async {
    final now = DateTime.now();
    final entry = LedgerEntry(
      id: _uuid.v4(),
      customerId: customerId,
      direction: direction,
      principalAmount: principalAmount.round(scale: 2),
      rate: rate,
      rateUnit: rateUnit,
      interestType: interestType,
      compoundingFrequency: compoundingFrequency,
      startDate: startDate,
      expectedSettlementDate: expectedSettlementDate,
      bookName: bookName.trim().isEmpty ? 'Personal' : bookName.trim(),
      notes: notes.trim(),
      createdAt: now,
      updatedAt: now,
    );
    final updated = [entry, ...state.entries];
    final customerName = customerById(customerId)?.name ?? 'Customer';
    final logs = [
      AuditLogEntry(
        id: _uuid.v4(),
        entityType: 'ledger_entry',
        entityId: entry.id,
        action: 'created',
        summary:
            '${direction == LedgerDirection.given ? "Lent" : "Borrowed"} ₹${entry.principalAmount} ($customerName)',
        timestamp: now,
      ),
      ...state.auditLogs,
    ];
    state = state.copyWith(entries: updated, auditLogs: logs);
    await Future.wait([
      _repo.saveEntries(updated),
      _repo.saveAuditLogs(logs),
    ]);
    return entry;
  }

  Future<PaymentRecord> recordPayment({
    required LedgerEntry entry,
    required Decimal amount,
    required DateTime paymentDate,
    required PaymentMethod method,
    required PaymentAllocationRule allocationRule,
    OverpaymentPolicy overpaymentPolicy = OverpaymentPolicy.reject,
    String notes = '',
  }) async {
    final now = DateTime.now();
    final currentSummary = settlementForEntry(entry, asOf: paymentDate);
    final allocation = _settlementService.allocatePayment(
      paymentAmount: amount,
      remainingInterest: currentSummary.remainingInterest,
      remainingPrincipal: currentSummary.remainingPrincipal,
      rule: allocationRule,
      overpaymentPolicy: overpaymentPolicy,
    );

    final payment = PaymentRecord(
      id: _uuid.v4(),
      ledgerEntryId: entry.id,
      amount: amount.round(scale: 2),
      paymentDate: paymentDate,
      method: method,
      allocationRule: allocationRule,
      allocatedToInterest: allocation.toInterest,
      allocatedToPrincipal: allocation.toPrincipal,
      advanceAmount: allocation.advanceAmount,
      notes: notes.trim(),
      createdAt: now,
    );

    final updatedPayments = [payment, ...state.payments];

    // Re-evaluate entry status as of today using event-based settlement.
    final updatedEntrySummary = _settlementService.calculateSettlement(
      entry: entry,
      payments: updatedPayments
          .where((p) => p.ledgerEntryId == entry.id)
          .toList(),
      asOfDate: now,
    );
    final isNowSettled =
        updatedEntrySummary.finalSettlementAmount <= Decimal.zero;

    final updatedEntries = [
      for (final e in state.entries)
        e.id == entry.id
            ? e.copyWith(
                status:
                    isNowSettled ? LedgerStatus.settled : LedgerStatus.active,
                updatedAt: now,
              )
            : e,
    ];

    final logs = [
      AuditLogEntry(
        id: _uuid.v4(),
        entityType: 'payment',
        entityId: payment.id,
        action: isNowSettled ? 'settled' : 'created',
        summary:
            'Payment ₹${payment.amount} (${method.name}) → Interest ₹${allocation.toInterest}, Principal ₹${allocation.toPrincipal}',
        timestamp: now,
      ),
      ...state.auditLogs,
    ];

    state = state.copyWith(
      payments: updatedPayments,
      entries: updatedEntries,
      auditLogs: logs,
    );
    await Future.wait([
      _repo.savePayments(updatedPayments),
      _repo.saveEntries(updatedEntries),
      _repo.saveAuditLogs(logs),
    ]);
    return payment;
  }

  Future<void> reversePayment(
    String paymentId, {
    String reason = 'Payment reversed',
  }) async {
    final target = state.payments.where((p) => p.id == paymentId).firstOrNull;
    if (target == null || target.isReversed) return;

    final now = DateTime.now();
    final updatedPayments = [
      for (final p in state.payments)
        p.id == paymentId
            ? p.copyWith(
                isReversed: true,
                notes: p.notes.isEmpty ? reason : '${p.notes} [Reversed: $reason]',
              )
            : p,
    ];

    final updatedEntries = <LedgerEntry>[];
    for (final e in state.entries) {
      if (e.id == target.ledgerEntryId) {
        final summary = _settlementService.calculateSettlement(
          entry: e,
          payments: updatedPayments
              .where((p) => p.ledgerEntryId == e.id)
              .toList(),
          asOfDate: now,
        );
        updatedEntries.add(
          e.copyWith(
            status: summary.finalSettlementAmount <= Decimal.zero
                ? LedgerStatus.settled
                : LedgerStatus.active,
            updatedAt: now,
          ),
        );
      } else {
        updatedEntries.add(e);
      }
    }

    final logs = [
      AuditLogEntry(
        id: _uuid.v4(),
        entityType: 'payment',
        entityId: paymentId,
        action: 'reversed',
        summary: 'Reversed payment ₹${target.amount}: $reason',
        timestamp: now,
      ),
      ...state.auditLogs,
    ];

    state = state.copyWith(
      payments: updatedPayments,
      entries: updatedEntries,
      auditLogs: logs,
    );
    await Future.wait([
      _repo.savePayments(updatedPayments),
      _repo.saveEntries(updatedEntries),
      _repo.saveAuditLogs(logs),
    ]);
  }

  Future<void> saveCalculation({
    required String title,
    required InterestCalculationInput input,
    required InterestCalculationResult result,
  }) async {
    final calc = SavedCalculation(
      id: _uuid.v4(),
      title: title.trim().isEmpty ? 'Vaddi Calculation' : title.trim(),
      principal: result.principal,
      rate: input.rate,
      rateUnit: input.rateUnit,
      interestType: input.interestType,
      compoundingFrequency: input.compoundingFrequency,
      startDate: input.startDate,
      endDate: input.endDate,
      interestAmount: result.interestAmount,
      totalPayable: result.totalPayable,
      createdAt: DateTime.now(),
    );
    final updated = [calc, ...state.savedCalculations];
    state = state.copyWith(savedCalculations: updated);
    await _repo.saveCalculations(updated);
  }

  Future<void> deleteSavedCalculation(String id) async {
    final updated =
        state.savedCalculations.where((c) => c.id != id).toList();
    state = state.copyWith(savedCalculations: updated);
    await _repo.saveCalculations(updated);
  }

  Future<void> deleteEntry(String entryId) async {
    final target = state.entries.where((e) => e.id == entryId).firstOrNull;
    if (target == null) return;

    final updatedEntries =
        state.entries.where((e) => e.id != entryId).toList();
    final updatedPayments =
        state.payments.where((p) => p.ledgerEntryId != entryId).toList();
    final customerName = customerById(target.customerId)?.name ?? 'Customer';
    final logs = [
      AuditLogEntry(
        id: _uuid.v4(),
        entityType: 'ledger_entry',
        entityId: entryId,
        action: 'deleted',
        summary: 'Deleted entry ₹${target.principalAmount} ($customerName)',
        timestamp: DateTime.now(),
      ),
      ...state.auditLogs,
    ];

    state = state.copyWith(
      entries: updatedEntries,
      payments: updatedPayments,
      auditLogs: logs,
    );
    await Future.wait([
      _repo.saveEntries(updatedEntries),
      _repo.savePayments(updatedPayments),
      _repo.saveAuditLogs(logs),
    ]);
  }

  Future<void> deletePayment(String paymentId) async {
    final target = state.payments.where((p) => p.id == paymentId).firstOrNull;
    if (target == null) return;

    final updatedPayments =
        state.payments.where((p) => p.id != paymentId).toList();
    final now = DateTime.now();

    // Re-evaluate parent entry status if it was marked settled.
    final updatedEntries = <LedgerEntry>[];
    for (final e in state.entries) {
      if (e.id == target.ledgerEntryId) {
        final remainingPayments = updatedPayments
            .where((p) => p.ledgerEntryId == e.id)
            .toList();
        final summary = _settlementService.calculateSettlement(
          entry: e,
          payments: remainingPayments,
          asOfDate: now,
        );
        final nextStatus = summary.finalSettlementAmount <= Decimal.zero
            ? LedgerStatus.settled
            : LedgerStatus.active;
        updatedEntries.add(e.copyWith(status: nextStatus, updatedAt: now));
      } else {
        updatedEntries.add(e);
      }
    }

    final logs = [
      AuditLogEntry(
        id: _uuid.v4(),
        entityType: 'payment',
        entityId: paymentId,
        action: 'deleted',
        summary: 'Deleted payment ₹${target.amount}',
        timestamp: now,
      ),
      ...state.auditLogs,
    ];

    state = state.copyWith(
      payments: updatedPayments,
      entries: updatedEntries,
      auditLogs: logs,
    );
    await Future.wait([
      _repo.savePayments(updatedPayments),
      _repo.saveEntries(updatedEntries),
      _repo.saveAuditLogs(logs),
    ]);
  }

  Future<void> deleteAuditLog(String logId) async {
    final updated = state.auditLogs.where((l) => l.id != logId).toList();
    state = state.copyWith(auditLogs: updated);
    await _repo.saveAuditLogs(updated);
  }

  Future<void> clearAllData() async {
    state = const LedgerState(isLoading: false);
    await Future.wait([
      _repo.saveCustomers(const []),
      _repo.saveEntries(const []),
      _repo.savePayments(const []),
      _repo.saveAuditLogs(const []),
      _repo.saveCalculations(const []),
    ]);
  }

  LedgerDataSnapshot currentSnapshot() => LedgerDataSnapshot(
        customers: state.customers,
        entries: state.entries,
        payments: state.payments,
        auditLogs: state.auditLogs,
        savedCalculations: state.savedCalculations,
      );

  Future<void> restoreSnapshot(LedgerDataSnapshot snapshot) async {
    state = LedgerState(
      customers: snapshot.customers,
      entries: snapshot.entries,
      payments: snapshot.payments,
      auditLogs: snapshot.auditLogs,
      savedCalculations: snapshot.savedCalculations,
      isLoading: false,
    );
    await Future.wait([
      _repo.saveCustomers(snapshot.customers),
      _repo.saveEntries(snapshot.entries),
      _repo.savePayments(snapshot.payments),
      _repo.saveAuditLogs(snapshot.auditLogs),
      _repo.saveCalculations(snapshot.savedCalculations),
    ]);
  }
}

final ledgerProvider = NotifierProvider<LedgerNotifier, LedgerState>(
  LedgerNotifier.new,
);
