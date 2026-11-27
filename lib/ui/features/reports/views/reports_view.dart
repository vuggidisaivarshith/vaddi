import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'package:vaddi_pro/domain/services/export_service.dart';
import 'package:vaddi_pro/domain/services/reminder_service.dart';
import 'package:vaddi_pro/l10n/app_localizations.dart';
import 'package:vaddi_pro/ui/core/utils/formatters.dart';
import 'package:vaddi_pro/ui/core/widgets/ad_banner_slot.dart';
import 'package:vaddi_pro/ui/features/ledger/view_models/ledger_view_model.dart';

class ReportsView extends ConsumerWidget {
  const ReportsView({super.key});

  static const _exportService = ExportService();
  static const _reminderService = ReminderService();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(ledgerProvider);
    final notifier = ref.read(ledgerProvider.notifier);
    final totals = notifier.computeDashboardTotals();
    final reminders = _reminderService.buildReminders(entries: state.entries);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.reportsPlaceholderTitle)),
      bottomNavigationBar: const AdBannerSlot(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _PortfolioChartCard(
            lent: totals.lentOutstanding,
            borrowed: totals.borrowedOutstanding,
            receivable: totals.interestReceivable,
            payable: totals.interestPayable,
          ),
          const SizedBox(height: 16),
          Text(
            'Export & Documents',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.picture_as_pdf_outlined),
                  title: Text(l10n.exportPdfTitle),
                  subtitle: Text(l10n.exportPdfSubtitle),
                  onTap: () async {
                    final bytes = await _exportService.generateLedgerPdf(
                      customers: state.customers,
                      entries: state.entries,
                      payments: state.payments,
                    );
                    await Printing.layoutPdf(
                      onLayout: (_) async => bytes,
                      name: 'vaddi_pro_statement.pdf',
                    );
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.table_chart_outlined),
                  title: Text(l10n.exportCsvTitle),
                  subtitle: Text(l10n.exportCsvSubtitle),
                  onTap: () async {
                    final csv = _exportService.generateLedgerCsv(
                      customers: state.customers,
                      entries: state.entries,
                      payments: state.payments,
                    );
                    await Clipboard.setData(ClipboardData(text: csv));
                    await Share.share(csv, subject: 'Vaddi Pro Ledger CSV');
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.csvCopiedShared),
                        ),
                      );
                    }
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: Text(l10n.promissoryNoteTitle),
                  subtitle: Text(l10n.promissoryNoteSubtitle),
                  onTap: () => _showPromissoryNoteDialog(context),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Payment Reminders (${reminders.length})',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          if (reminders.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'No upcoming settlement dates set. Set an expected settlement date when adding a ledger entry to track reminders here.',
                ),
              ),
            )
          else
            for (final r in reminders)
              Card(
                child: ListTile(
                  onTap: () => context.go('/ledger/entry/${r.entry.id}'),
                  leading: Icon(
                    r.urgency == ReminderUrgency.overdue
                        ? Icons.warning_amber_rounded
                        : Icons.notifications_active_outlined,
                    color: r.urgency == ReminderUrgency.overdue
                        ? theme.colorScheme.error
                        : Colors.amber.shade800,
                  ),
                  title: Text(
                    notifier.customerById(r.entry.customerId)?.name ??
                        'Customer',
                  ),
                  subtitle: Text(
                    r.daysRemaining < 0
                        ? 'Overdue by ${-r.daysRemaining} day(s) (${AppFormatters.date(r.dueDate)})'
                        : r.daysRemaining == 0
                            ? 'Due today (${AppFormatters.date(r.dueDate)})'
                            : 'Due in ${r.daysRemaining} day(s) (${AppFormatters.date(r.dueDate)})',
                  ),
                  trailing: Text(
                    AppFormatters.currency(r.entry.principalAmount),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
        ],
      ),
    );
  }

  Future<void> _showPromissoryNoteDialog(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final lenderController = TextEditingController();
    final borrowerController = TextEditingController();
    final principalController = TextEditingController(text: '100000');
    final interestController =
        TextEditingController(text: 'Rs. 2 per Rs. 100 per month');
    final repaymentController =
        TextEditingController(text: 'Repayable on demand or within 12 months');
    final agreementDate = DateTime.now();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.promissoryNoteTitle),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.promissoryNoteSubtitle,
                style: const TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: lenderController,
                decoration: InputDecoration(labelText: l10n.lenderNameLabel),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: borrowerController,
                decoration: InputDecoration(labelText: l10n.borrowerNameLabel),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: principalController,
                keyboardType: TextInputType.number,
                decoration:
                    InputDecoration(labelText: l10n.principalAmount),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: interestController,
                decoration:
                    InputDecoration(labelText: l10n.interestTermsLabel),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: repaymentController,
                decoration:
                    InputDecoration(labelText: l10n.repaymentTermsLabel),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () async {
              final bytes = await _exportService.generatePromissoryNotePdf(
                lenderName: lenderController.text.trim().isEmpty
                    ? 'Lender'
                    : lenderController.text.trim(),
                borrowerName: borrowerController.text.trim().isEmpty
                    ? 'Borrower'
                    : borrowerController.text.trim(),
                principalAmount: principalController.text.trim(),
                interestTerms: interestController.text.trim(),
                agreementDate: agreementDate,
                repaymentTerms: repaymentController.text.trim(),
              );
              if (dialogContext.mounted) {
                Navigator.of(dialogContext).pop();
              }
              await Printing.layoutPdf(
                onLayout: (_) async => bytes,
                name: 'promissory_note_template.pdf',
              );
            },
            child: Text(l10n.generatePdf),
          ),
        ],
      ),
    );
  }
}

class _PortfolioChartCard extends StatelessWidget {
  const _PortfolioChartCard({
    required this.lent,
    required this.borrowed,
    required this.receivable,
    required this.payable,
  });

  final Decimal lent;
  final Decimal borrowed;
  final Decimal receivable;
  final Decimal payable;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lentDouble = double.parse(lent.toString());
    final borrowedDouble = double.parse(borrowed.toString());
    final total = lentDouble + borrowedDouble;
    final lentRatio = total > 0 ? (lentDouble / total).clamp(0.0, 1.0) : 0.5;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppLocalizations.of(context)!.portfolioBreakdown,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                height: 14,
                child: Row(
                  children: [
                    Expanded(
                      flex: (lentRatio * 100).round().clamp(1, 99),
                      child: Container(color: Colors.teal),
                    ),
                    Expanded(
                      flex: ((1 - lentRatio) * 100).round().clamp(1, 99),
                      child: Container(color: Colors.deepOrange),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Lent: ${AppFormatters.currency(lent)}',
                  style: const TextStyle(
                    color: Colors.teal,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Borrowed: ${AppFormatters.currency(borrowed)}',
                  style: const TextStyle(
                    color: Colors.deepOrange,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const Divider(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Interest Receivable: ${AppFormatters.currency(receivable)}'),
                Text('Payable: ${AppFormatters.currency(payable)}'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
