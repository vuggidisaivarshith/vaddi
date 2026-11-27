import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vaddi_pro/domain/models/ledger_models.dart';
import 'package:vaddi_pro/ui/core/utils/formatters.dart';
import 'package:vaddi_pro/ui/features/ledger/view_models/ledger_view_model.dart';

class CustomerDetailView extends ConsumerWidget {
  const CustomerDetailView({super.key, required this.customerId});

  final String customerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(ledgerProvider);
    final notifier = ref.read(ledgerProvider.notifier);
    final customer = notifier.customerById(customerId);

    if (customer == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Customer')),
        body: const Center(child: Text('Customer not found.')),
      );
    }

    final entries =
        state.entries.where((e) => e.customerId == customer.id).toList();
    var totalLentDue = Decimal.zero;
    var totalBorrowedDue = Decimal.zero;

    for (final entry in entries) {
      if (entry.status == LedgerStatus.settled) continue;
      final summary = notifier.settlementForEntry(entry);
      if (entry.direction == LedgerDirection.given) {
        totalLentDue += summary.finalSettlementAmount;
      } else {
        totalBorrowedDue += summary.finalSettlementAmount;
      }
    }

    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(customer.name),
        actions: [
          IconButton(
            tooltip: 'Edit Customer',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => _showEditDialog(context, notifier, customer),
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
                  Text(
                    customer.name,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (customer.phone.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text('Phone: ${customer.phone}'),
                  ],
                  if (customer.address.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text('Address: ${customer.address}'),
                  ],
                  if (customer.notes.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text('Notes: ${customer.notes}'),
                  ],
                  const Divider(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Receivable: ${AppFormatters.currency(totalLentDue)}',
                        style: const TextStyle(
                          color: Colors.teal,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Payable: ${AppFormatters.currency(totalBorrowedDue)}',
                        style: const TextStyle(
                          color: Colors.deepOrange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Transactions (${entries.length})',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          if (entries.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('No ledger entries for this customer yet.'),
              ),
            )
          else
            for (final entry in entries)
              Card(
                child: ListTile(
                  onTap: () => context.go('/ledger/entry/${entry.id}'),
                  leading: Icon(
                    entry.direction == LedgerDirection.given
                        ? Icons.arrow_upward
                        : Icons.arrow_downward,
                    color: entry.direction == LedgerDirection.given
                        ? Colors.teal
                        : Colors.deepOrange,
                  ),
                  title: Text(AppFormatters.currency(entry.principalAmount)),
                  subtitle: Text(
                    '${entry.bookName} • ${AppFormatters.date(entry.startDate)}',
                  ),
                  trailing: Chip(
                    label: Text(
                      entry.status == LedgerStatus.settled ? 'Settled' : 'Active',
                    ),
                  ),
                ),
              ),
        ],
      ),
    );
  }

  Future<void> _showEditDialog(
    BuildContext context,
    LedgerNotifier notifier,
    Customer customer,
  ) async {
    final nameController = TextEditingController(text: customer.name);
    final phoneController = TextEditingController(text: customer.phone);
    final addressController = TextEditingController(text: customer.address);
    final notesController = TextEditingController(text: customer.notes);

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit Customer'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Full Name *'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Phone Number'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: addressController,
                decoration: const InputDecoration(labelText: 'Address'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: notesController,
                decoration: const InputDecoration(labelText: 'Notes'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              if (nameController.text.trim().isEmpty) return;
              await notifier.updateCustomer(
                customer.copyWith(
                  name: nameController.text.trim(),
                  phone: phoneController.text.trim(),
                  address: addressController.text.trim(),
                  notes: notesController.text.trim(),
                ),
              );
              if (dialogContext.mounted) {
                Navigator.of(dialogContext).pop();
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
