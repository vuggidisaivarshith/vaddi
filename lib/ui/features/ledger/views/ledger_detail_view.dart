import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:vaddi_pro/domain/models/ledger_models.dart';
import 'package:vaddi_pro/domain/models/payment_models.dart';
import 'package:vaddi_pro/ui/core/theme/app_theme.dart';
import 'package:vaddi_pro/ui/core/utils/formatters.dart';
import 'package:vaddi_pro/ui/core/widgets/fintech_widgets.dart';
import 'package:vaddi_pro/ui/features/ledger/view_models/ledger_view_model.dart';

class LedgerDetailView extends ConsumerWidget {
  const LedgerDetailView({super.key, required this.entryId});

  final String entryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(ledgerProvider);
    final notifier = ref.read(ledgerProvider.notifier);

    final entry = state.entries.where((e) => e.id == entryId).firstOrNull;
    if (entry == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Entry Details')),
        body: const Center(child: Text('Ledger entry not found.')),
      );
    }

    final customer = notifier.customerById(entry.customerId);
    final summary = notifier.settlementForEntry(entry);
    final payments = notifier.paymentsForEntry(entry.id);
    final auditLogs = notifier.auditLogsForEntry(entry.id);
    final theme = Theme.of(context);
    final isGiven = entry.direction == LedgerDirection.given;

    return Scaffold(
      appBar: AppBar(
        title: Text(customer?.name ?? 'Ledger Entry'),
        actions: [
          IconButton(
            tooltip: 'Share Payment Summary',
            icon: const Icon(Icons.share_outlined),
            onPressed: () async {
              final message =
                  'Vaddi Pro Summary for ${customer?.name ?? "Customer"}\n'
                  'Type: ${isGiven ? "Given" : "Taken"}\n'
                  'Start Date: ${AppFormatters.date(entry.startDate)}\n'
                  'Principal: ${AppFormatters.currency(summary.originalPrincipal)}\n'
                  'Accrued Interest: ${AppFormatters.currency(summary.accruedInterest)}\n'
                  'Total Due (as of ${AppFormatters.date(summary.asOfDate)}): '
                  '${AppFormatters.currency(summary.finalSettlementAmount)}';
              await Share.share(message, subject: 'Vaddi Pro Reminder');
            },
          ),
          IconButton(
            tooltip: 'Delete Entry',
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Delete Entry?'),
                  content: const Text(
                    'This will permanently remove this ledger entry and its recorded payments.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(dialogContext).pop(false),
                      child: const Text('Cancel'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.of(dialogContext).pop(true),
                      child: const Text('Delete'),
                    ),
                  ],
                ),
              );
              if (confirmed == true) {
                await notifier.deleteEntry(entry.id);
                if (context.mounted) {
                  context.pop();
                }
              }
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Chip(
              label: Text(
                entry.status == LedgerStatus.settled ? 'Settled' : 'Active',
              ),
              backgroundColor: entry.status == LedgerStatus.settled
                  ? Colors.green.withValues(alpha: 0.15)
                  : theme.colorScheme.primaryContainer,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isGiven ? 'Money Given (Lent)' : 'Money Taken (Borrowed)',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: isGiven ? Colors.teal : Colors.deepOrange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Since ${AppFormatters.date(entry.startDate)}',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppFormatters.currency(entry.principalAmount),
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (customer != null && customer.phone.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Phone: ${customer.phone}',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                  if (entry.notes.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(entry.notes, style: theme.textTheme.bodyMedium),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: theme.colorScheme.primaryContainer.withValues(alpha: 0.35),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Settlement Summary (as of Today)',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(height: 20),
                  _KVRow(
                    'Original Principal',
                    AppFormatters.currency(summary.originalPrincipal),
                  ),
                  _KVRow(
                    'Accrued Interest',
                    AppFormatters.currency(summary.accruedInterest),
                  ),
                  _KVRow(
                    'Principal Paid',
                    AppFormatters.currency(summary.principalPaid),
                  ),
                  _KVRow(
                    'Interest Paid',
                    AppFormatters.currency(summary.interestPaid),
                  ),
                  const Divider(height: 20),
                  _KVRow(
                    'Remaining Principal',
                    AppFormatters.currency(summary.remainingPrincipal),
                  ),
                  _KVRow(
                    'Remaining Interest',
                    AppFormatters.currency(summary.remainingInterest),
                  ),
                  const SizedBox(height: 8),
                  _KVRow(
                    'Final Settlement Amount',
                    AppFormatters.currency(summary.finalSettlementAmount),
                    bold: true,
                  ),
                  if (entry.status != LedgerStatus.settled) ...[
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => _showPaymentDialog(
                              context,
                              notifier,
                              entry,
                              summary,
                            ),
                            icon: const Icon(Icons.payments_outlined),
                            label: const Text('Partial Payment'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () => _showPaymentDialog(
                              context,
                              notifier,
                              entry,
                              summary,
                              prefillFullSettlement: true,
                            ),
                            icon: const Icon(Icons.check_circle_outline),
                            label: const Text('Full Settle'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Payment History (${payments.length})',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          if (payments.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('No payments recorded yet.'),
              ),
            )
          else
            for (final p in payments)
              Card(
                child: ListTile(
                  leading: const Icon(Icons.receipt_long_outlined),
                  title: Text(AppFormatters.currency(p.amount)),
                  subtitle: Text(
                    '${AppFormatters.date(p.paymentDate)} • ${p.method.name.toUpperCase()}\n'
                    'Interest: ${AppFormatters.currency(p.allocatedToInterest)} | '
                    'Principal: ${AppFormatters.currency(p.allocatedToPrincipal)}',
                  ),
                  isThreeLine: true,
                  trailing: IconButton(
                    tooltip: 'Delete Payment',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (dialogContext) => AlertDialog(
                          title: const Text('Delete Payment?'),
                          content: Text(
                            'Delete payment of ${AppFormatters.currency(p.amount)} and recalculate balance?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () =>
                                  Navigator.of(dialogContext).pop(false),
                              child: const Text('Cancel'),
                            ),
                            FilledButton(
                              onPressed: () =>
                                  Navigator.of(dialogContext).pop(true),
                              child: const Text('Delete'),
                            ),
                          ],
                        ),
                      );
                      if (confirmed == true) {
                        await notifier.deletePayment(p.id);
                      }
                    },
                  ),
                ),
              ),
          const SizedBox(height: 20),
          Text(
            'Audit Trail (${auditLogs.length})',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          for (final log in auditLogs)
            ListTile(
              dense: true,
              leading: const Icon(Icons.history, size: 18),
              title: Text(log.summary),
              subtitle: Text(AppFormatters.dateTime(log.timestamp)),
              trailing: IconButton(
                tooltip: 'Delete Log',
                icon: const Icon(Icons.close, size: 18),
                onPressed: () => notifier.deleteAuditLog(log.id),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _showPaymentDialog(
    BuildContext context,
    LedgerNotifier notifier,
    LedgerEntry entry,
    SettlementSummary summary, {
    bool prefillFullSettlement = false,
  }) async {
    final amountController = TextEditingController(
      text: prefillFullSettlement
          ? summary.finalSettlementAmount.toString()
          : '',
    );
    final notesController = TextEditingController();
    var method = PaymentMethod.cash;
    var rule = PaymentAllocationRule.interestFirst;
    final paymentDate = DateTime.now();
    var reviewing = false;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) {
          final parsedAmount = Decimal.tryParse(amountController.text.trim());
          return AlertDialog(
            title: Text(
              reviewing
                  ? 'Review & Confirm Payment'
                  : prefillFullSettlement
                      ? 'Full Settlement'
                      : 'Record Payment',
            ),
            content: SingleChildScrollView(
              child: reviewing && parsedAmount != null
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _KVRow(
                          'Payment Amount',
                          AppFormatters.currency(parsedAmount),
                          bold: true,
                        ),
                        _KVRow('Method', method.name.toUpperCase()),
                        _KVRow('Allocation', rule.name),
                        _KVRow('Date', AppFormatters.date(paymentDate)),
                        if (notesController.text.trim().isNotEmpty)
                          _KVRow('Notes', notesController.text.trim()),
                      ],
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextField(
                          controller: amountController,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.merge(AppTheme.tabularNumericStyle)
                              .copyWith(fontWeight: FontWeight.bold),
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'^\d*\.?\d{0,2}'),
                            ),
                          ],
                          decoration: const InputDecoration(
                            labelText: 'Payment Amount (₹)',
                            prefixText: '₹ ',
                          ),
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<PaymentMethod>(
                          initialValue: method,
                          decoration:
                              const InputDecoration(labelText: 'Method'),
                          items: const [
                            DropdownMenuItem(
                              value: PaymentMethod.cash,
                              child: Text('Cash'),
                            ),
                            DropdownMenuItem(
                              value: PaymentMethod.upi,
                              child: Text('UPI'),
                            ),
                            DropdownMenuItem(
                              value: PaymentMethod.bankTransfer,
                              child: Text('Bank Transfer'),
                            ),
                          ],
                          onChanged: (v) {
                            if (v != null) setState(() => method = v);
                          },
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<PaymentAllocationRule>(
                          initialValue: rule,
                          decoration: const InputDecoration(
                            labelText: 'Allocation Rule',
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: PaymentAllocationRule.interestFirst,
                              child: Text('Interest First'),
                            ),
                            DropdownMenuItem(
                              value: PaymentAllocationRule.principalFirst,
                              child: Text('Principal First'),
                            ),
                            DropdownMenuItem(
                              value: PaymentAllocationRule.proportional,
                              child: Text('Proportional'),
                            ),
                          ],
                          onChanged: (v) {
                            if (v != null) setState(() => rule = v);
                          },
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: notesController,
                          decoration: const InputDecoration(
                            labelText: 'Notes (optional)',
                          ),
                        ),
                      ],
                    ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  if (reviewing) {
                    setState(() => reviewing = false);
                  } else {
                    Navigator.of(dialogContext).pop();
                  }
                },
                child: Text(reviewing ? 'Back' : 'Cancel'),
              ),
              FilledButton(
                onPressed: () async {
                  final amount = Decimal.tryParse(amountController.text.trim());
                  if (amount == null || amount <= Decimal.zero) return;

                  if (!reviewing) {
                    setState(() => reviewing = true);
                    return;
                  }

                  // Persist to database BEFORE showing success animation.
                  try {
                    final record = await notifier.recordPayment(
                      entry: entry,
                      amount: amount,
                      paymentDate: paymentDate,
                      method: method,
                      allocationRule: rule,
                      notes: notesController.text,
                    );
                    final updatedSummary = notifier.settlementForEntry(entry);
                    HapticFeedback.mediumImpact();

                    if (dialogContext.mounted) {
                      Navigator.of(dialogContext).pop();
                    }
                    if (context.mounted) {
                      await showDialog<void>(
                        context: context,
                        builder: (_) => PaymentSuccessDialog(
                          amountFormatted:
                              AppFormatters.currency(record.amount),
                          remainingFormatted: AppFormatters.currency(
                            updatedSummary.finalSettlementAmount,
                          ),
                          onShareReceipt: () {
                            final receipt =
                                'Vaddi Pro Payment Receipt\n'
                                'Amount Paid: ${AppFormatters.currency(record.amount)}\n'
                                'Method: ${record.method.name.toUpperCase()}\n'
                                'Interest Paid: ${AppFormatters.currency(record.allocatedToInterest)}\n'
                                'Principal Paid: ${AppFormatters.currency(record.allocatedToPrincipal)}\n'
                                'Remaining Balance: ${AppFormatters.currency(updatedSummary.finalSettlementAmount)}';
                            Share.share(receipt, subject: 'Payment Receipt');
                          },
                        ),
                      );
                    }
                  } on ArgumentError catch (err) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(err.message.toString())),
                      );
                    }
                  }
                },
                child: Text(reviewing ? 'Confirm Payment' : 'Review'),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _KVRow extends StatelessWidget {
  const _KVRow(this.label, this.value, {this.bold = false});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final style = bold
        ? Theme.of(context)
            .textTheme
            .titleMedium
            ?.copyWith(fontWeight: FontWeight.bold)
        : Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(
            value,
            style: style?.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
