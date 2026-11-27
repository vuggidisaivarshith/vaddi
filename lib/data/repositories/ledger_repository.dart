import 'dart:convert';
import 'package:vaddi_pro/data/services/key_value_store.dart';
import 'package:vaddi_pro/domain/models/ledger_models.dart';
import 'package:vaddi_pro/domain/models/payment_models.dart';

/// Snapshot of all offline ledger data persisted on device.
class LedgerDataSnapshot {
  const LedgerDataSnapshot({
    required this.customers,
    required this.entries,
    required this.payments,
    required this.auditLogs,
    required this.savedCalculations,
  });

  final List<Customer> customers;
  final List<LedgerEntry> entries;
  final List<PaymentRecord> payments;
  final List<AuditLogEntry> auditLogs;
  final List<SavedCalculation> savedCalculations;
}

/// Repository managing offline persistence for customers, ledger entries,
/// payments, audit logs, and saved calculations.
class LedgerRepository {
  LedgerRepository({required KeyValueStore store}) : _store = store;

  final KeyValueStore _store;

  static const _customersKey = 'vaddi_pro_customers_v1';
  static const _entriesKey = 'vaddi_pro_entries_v1';
  static const _paymentsKey = 'vaddi_pro_payments_v1';
  static const _auditLogsKey = 'vaddi_pro_audit_logs_v1';
  static const _savedCalcsKey = 'vaddi_pro_saved_calcs_v1';

  Future<LedgerDataSnapshot> loadAll() async {
    final customers = await _loadList(_customersKey, Customer.fromJson);
    final entries = await _loadList(_entriesKey, LedgerEntry.fromJson);
    final payments = await _loadList(_paymentsKey, PaymentRecord.fromJson);
    final auditLogs = await _loadList(_auditLogsKey, AuditLogEntry.fromJson);
    final savedCalculations =
        await _loadList(_savedCalcsKey, SavedCalculation.fromJson);

    return LedgerDataSnapshot(
      customers: customers,
      entries: entries,
      payments: payments,
      auditLogs: auditLogs,
      savedCalculations: savedCalculations,
    );
  }

  Future<void> saveCustomers(List<Customer> items) =>
      _saveList(_customersKey, items.map((e) => e.toJson()).toList());

  Future<void> saveEntries(List<LedgerEntry> items) =>
      _saveList(_entriesKey, items.map((e) => e.toJson()).toList());

  Future<void> savePayments(List<PaymentRecord> items) =>
      _saveList(_paymentsKey, items.map((e) => e.toJson()).toList());

  Future<void> saveAuditLogs(List<AuditLogEntry> items) =>
      _saveList(_auditLogsKey, items.map((e) => e.toJson()).toList());

  Future<void> saveCalculations(List<SavedCalculation> items) =>
      _saveList(_savedCalcsKey, items.map((e) => e.toJson()).toList());

  Future<List<T>> _loadList<T>(
    String key,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    final raw = await _store.getString(key);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> _saveList(String key, List<Map<String, dynamic>> items) async {
    await _store.setString(key, jsonEncode(items));
  }
}
