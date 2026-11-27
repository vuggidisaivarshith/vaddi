import 'dart:convert';
import 'dart:typed_data';
import 'package:decimal/decimal.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:vaddi_pro/data/repositories/ledger_repository.dart';
import 'package:vaddi_pro/domain/models/ledger_models.dart';
import 'package:vaddi_pro/domain/models/payment_models.dart';
import 'package:vaddi_pro/domain/services/settlement_service.dart';

/// Generates CSV exports, PDF statements, Promissory Note PDFs,
/// and JSON backup/restore payloads.
class ExportService {
  const ExportService({
    SettlementService settlementService = const SettlementService(),
  }) : _settlementService = settlementService;

  final SettlementService _settlementService;

  static final _dateFmt = DateFormat('yyyy-MM-dd');

  /// Exports all ledger entries as an RFC-4180 CSV string.
  String generateLedgerCsv({
    required List<Customer> customers,
    required List<LedgerEntry> entries,
    required List<PaymentRecord> payments,
    DateTime? asOfDate,
  }) {
    final now = asOfDate ?? DateTime.now();
    final customerMap = {for (final c in customers) c.id: c};
    final buffer = StringBuffer()
      ..writeln(
        'Entry ID,Customer,Phone,Direction,Principal,Rate,Rate Unit,Interest Type,'
        'Start Date,Status,Accrued Interest,Remaining Principal,Remaining Interest,Total Due',
      );

    for (final entry in entries) {
      final customer = customerMap[entry.customerId];
      final entryPayments =
          payments.where((p) => p.ledgerEntryId == entry.id).toList();
      final summary = _settlementService.calculateSettlement(
        entry: entry,
        payments: entryPayments,
        asOfDate: now,
      );

      final row = [
        _csvEscape(entry.id),
        _csvEscape(customer?.name ?? 'Unknown'),
        _csvEscape(customer?.phone ?? ''),
        _csvEscape(entry.direction.name),
        entry.principalAmount.toString(),
        entry.rate.toString(),
        _csvEscape(entry.rateUnit.name),
        _csvEscape(entry.interestType.name),
        _dateFmt.format(entry.startDate),
        _csvEscape(entry.status.name),
        summary.accruedInterest.toString(),
        summary.remainingPrincipal.toString(),
        summary.remainingInterest.toString(),
        summary.finalSettlementAmount.toString(),
      ];
      buffer.writeln(row.join(','));
    }

    return buffer.toString();
  }

  /// Generates a PDF financial statement for all ledger entries.
  Future<Uint8List> generateLedgerPdf({
    required List<Customer> customers,
    required List<LedgerEntry> entries,
    required List<PaymentRecord> payments,
    DateTime? asOfDate,
  }) async {
    final now = asOfDate ?? DateTime.now();
    final customerMap = {for (final c in customers) c.id: c};
    final doc = pw.Document();

    var totalLent = Decimal.zero;
    var totalBorrowed = Decimal.zero;
    var totalDue = Decimal.zero;

    final rows = <List<String>>[];
    for (final entry in entries) {
      final customer = customerMap[entry.customerId];
      final entryPayments =
          payments.where((p) => p.ledgerEntryId == entry.id).toList();
      final summary = _settlementService.calculateSettlement(
        entry: entry,
        payments: entryPayments,
        asOfDate: now,
      );

      if (entry.status == LedgerStatus.active) {
        if (entry.direction == LedgerDirection.given) {
          totalLent += summary.remainingPrincipal;
        } else {
          totalBorrowed += summary.remainingPrincipal;
        }
        totalDue += summary.finalSettlementAmount;
      }

      rows.add([
        customer?.name ?? 'Unknown',
        entry.direction == LedgerDirection.given ? 'Given' : 'Taken',
        _dateFmt.format(entry.startDate),
        'Rs. ${entry.principalAmount}',
        'Rs. ${summary.accruedInterest}',
        'Rs. ${summary.finalSettlementAmount}',
        entry.status.name.toUpperCase(),
      ]);
    }

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          pw.Header(
            level: 0,
            child: pw.Text(
              'Vaddi Pro - Financial Ledger Statement',
              style: const pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.Text('Generated on ${_dateFmt.format(now)}'),
          pw.SizedBox(height: 12),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text('Active Lent: Rs. $totalLent'),
              pw.Text('Active Borrowed: Rs. $totalBorrowed'),
              pw.Text('Net Active Due: Rs. $totalDue'),
            ],
          ),
          pw.SizedBox(height: 16),
          pw.TableHelper.fromTextArray(
            headers: const [
              'Customer',
              'Type',
              'Start Date',
              'Principal',
              'Interest',
              'Balance Due',
              'Status',
            ],
            data: rows,
            headerStyle: const pw.TextStyle(fontWeight: pw.FontWeight.bold),
            cellAlignment: pw.Alignment.centerLeft,
          ),
        ],
      ),
    );

    return doc.save();
  }

  /// Generates a printable Promissory Note PDF template.
  ///
  /// Explicitly marks the document as a non-legal personal template.
  Future<Uint8List> generatePromissoryNotePdf({
    required String lenderName,
    required String borrowerName,
    required String principalAmount,
    required String interestTerms,
    required DateTime agreementDate,
    required String repaymentTerms,
  }) async {
    final doc = pw.Document();
    doc.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Container(
              width: double.infinity,
              padding: const pw.EdgeInsets.all(8),
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: PdfColors.grey700),
                color: PdfColors.grey200,
              ),
              child: pw.Text(
                'TEMPLATE ONLY - NOT A LEGALLY VALIDATED AGREEMENT. '
                'Consult a qualified legal professional before executing.',
                style: const pw.TextStyle(
                  fontSize: 10,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            pw.SizedBox(height: 20),
            pw.Center(
              child: pw.Text(
                'PROMISSORY NOTE (TEMPLATE)',
                style: const pw.TextStyle(
                  fontSize: 20,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            pw.SizedBox(height: 20),
            pw.Text('Date: ${_dateFmt.format(agreementDate)}'),
            pw.Text('Principal Amount: Rs. $principalAmount'),
            pw.SizedBox(height: 16),
            pw.Text(
              'I, $borrowerName ("Borrower"), acknowledge receipt of Rs. $principalAmount '
              'from $lenderName ("Lender") on ${_dateFmt.format(agreementDate)} and '
              'promise to repay the principal together with interest under the terms below.',
              style: const pw.TextStyle(lineSpacing: 4),
            ),
            pw.SizedBox(height: 16),
            pw.Text(
              'Interest Terms:',
              style: const pw.TextStyle(fontWeight: pw.FontWeight.bold),
            ),
            pw.Text(interestTerms),
            pw.SizedBox(height: 12),
            pw.Text(
              'Repayment Terms:',
              style: const pw.TextStyle(fontWeight: pw.FontWeight.bold),
            ),
            pw.Text(repaymentTerms),
            pw.Spacer(),
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Container(width: 180, height: 1, color: PdfColors.black),
                    pw.SizedBox(height: 4),
                    pw.Text('Borrower Signature ($borrowerName)'),
                  ],
                ),
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Container(width: 180, height: 1, color: PdfColors.black),
                    pw.SizedBox(height: 4),
                    pw.Text('Lender Signature ($lenderName)'),
                  ],
                ),
              ],
            ),
            pw.SizedBox(height: 24),
            pw.Text('Witness 1: ________________________   Witness 2: ________________________'),
          ],
        ),
      ),
    );

    return doc.save();
  }

  /// Serializes the entire offline ledger snapshot into a versioned JSON backup.
  String exportBackupJson(LedgerDataSnapshot snapshot) {
    final payload = {
      'schemaVersion': 1,
      'exportedAt': DateTime.now().toIso8601String(),
      'customers': snapshot.customers.map((e) => e.toJson()).toList(),
      'entries': snapshot.entries.map((e) => e.toJson()).toList(),
      'payments': snapshot.payments.map((e) => e.toJson()).toList(),
      'auditLogs': snapshot.auditLogs.map((e) => e.toJson()).toList(),
      'savedCalculations':
          snapshot.savedCalculations.map((e) => e.toJson()).toList(),
    };
    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  /// Parses and validates a JSON backup string into a [LedgerDataSnapshot].
  LedgerDataSnapshot parseBackupJson(String rawJson) {
    final decoded = jsonDecode(rawJson);
    if (decoded is! Map<String, dynamic> ||
        decoded['schemaVersion'] != 1) {
      throw const FormatException('Invalid or unsupported Vaddi Pro backup.');
    }

    List<T> parseList<T>(
      String key,
      T Function(Map<String, dynamic>) fromJson,
    ) {
      final list = decoded[key] as List<dynamic>? ?? const [];
      return list.map((e) => fromJson(e as Map<String, dynamic>)).toList();
    }

    return LedgerDataSnapshot(
      customers: parseList('customers', Customer.fromJson),
      entries: parseList('entries', LedgerEntry.fromJson),
      payments: parseList('payments', PaymentRecord.fromJson),
      auditLogs: parseList('auditLogs', AuditLogEntry.fromJson),
      savedCalculations:
          parseList('savedCalculations', SavedCalculation.fromJson),
    );
  }

  String _csvEscape(String value) {
    if (value.contains(',') || value.contains('"') || value.contains('\n')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }
}
