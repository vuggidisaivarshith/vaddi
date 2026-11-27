import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vaddi_pro/domain/models/interest_models.dart';
import 'package:vaddi_pro/domain/models/ledger_models.dart';
import 'package:vaddi_pro/l10n/app_localizations.dart';
import 'package:vaddi_pro/ui/core/theme/app_theme.dart';
import 'package:vaddi_pro/ui/core/utils/formatters.dart';
import 'package:vaddi_pro/ui/core/widgets/fintech_widgets.dart';
import 'package:vaddi_pro/ui/features/ledger/view_models/ledger_view_model.dart';

enum _LedgerFilter { all, given, taken, active, settled }

class LedgerView extends ConsumerStatefulWidget {
  const LedgerView({super.key});

  @override
  ConsumerState<LedgerView> createState() => _LedgerViewState();
}

class _LedgerViewState extends ConsumerState<LedgerView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  String _searchQuery = '';
  String _selectedBook = 'All';
  _LedgerFilter _filter = _LedgerFilter.all;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(ledgerProvider);
    final notifier = ref.read(ledgerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.navLedger),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Entries'),
            Tab(text: 'Customers'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          if (_tabController.index == 1) {
            _showAddCustomerDialog(context, notifier);
          } else {
            _showAddEntryDialog(context, state, notifier);
          }
        },
        icon: const Icon(Icons.add),
        label: AnimatedBuilder(
          animation: _tabController,
          builder: (context, _) => Text(
            _tabController.index == 1 ? 'Add Customer' : 'Add Entry',
          ),
        ),
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: TextField(
                    decoration: const InputDecoration(
                      hintText: 'Search customer, phone, or notes...',
                      prefixIcon: Icon(Icons.search),
                    ),
                    onChanged: (v) =>
                        setState(() => _searchQuery = v.trim().toLowerCase()),
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildEntriesTab(context, state, notifier),
                      _buildCustomersTab(context, state, notifier),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildEntriesTab(
    BuildContext context,
    LedgerState state,
    LedgerNotifier notifier,
  ) {
    final books = {
      'All',
      'Personal',
      'Business',
      ...state.entries.map((e) => e.bookName),
    }.toList();

    final filtered = state.entries.where((entry) {
      if (_selectedBook != 'All' && entry.bookName != _selectedBook) {
        return false;
      }
      switch (_filter) {
        case _LedgerFilter.all:
          break;
        case _LedgerFilter.given:
          if (entry.direction != LedgerDirection.given) return false;
        case _LedgerFilter.taken:
          if (entry.direction != LedgerDirection.taken) return false;
        case _LedgerFilter.active:
          if (entry.status != LedgerStatus.active) return false;
        case _LedgerFilter.settled:
          if (entry.status != LedgerStatus.settled) return false;
      }

      if (_searchQuery.isEmpty) return true;
      final customer = notifier.customerById(entry.customerId);
      final name = customer?.name.toLowerCase() ?? '';
      final phone = customer?.phone.toLowerCase() ?? '';
      return name.contains(_searchQuery) ||
          phone.contains(_searchQuery) ||
          entry.notes.toLowerCase().contains(_searchQuery);
    }).toList();

    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            children: [
              DropdownButton<String>(
                value: books.contains(_selectedBook) ? _selectedBook : 'All',
                underline: const SizedBox.shrink(),
                items: [
                  for (final b in books)
                    DropdownMenuItem(value: b, child: Text('Book: $b')),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => _selectedBook = v);
                },
              ),
              const SizedBox(width: 8),
              for (final f in _LedgerFilter.values)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    selected: _filter == f,
                    label: Text(
                      f.name[0].toUpperCase() + f.name.substring(1),
                    ),
                    onSelected: (_) => setState(() => _filter = f),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: filtered.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'No ledger entries yet. Tap "+ Add Entry" to record money given or taken.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final entry = filtered[index];
                    final customer = notifier.customerById(entry.customerId);
                    final summary = notifier.settlementForEntry(entry);
                    final isGiven = entry.direction == LedgerDirection.given;
                    final semantic =
                        Theme.of(context).extension<AppSemanticColors>();
                    final isOverdue = entry.status == LedgerStatus.active &&
                        entry.expectedSettlementDate != null &&
                        entry.expectedSettlementDate!.isBefore(DateTime.now());

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        child: ExpansionTile(
                          shape: const Border(),
                          collapsedShape: const Border(),
                          leading: StatusBadge(
                            label: isGiven ? 'Given' : 'Taken',
                            icon: isGiven
                                ? Icons.arrow_upward
                                : Icons.arrow_downward,
                            color: isGiven
                                ? Theme.of(context).colorScheme.primary
                                : (semantic?.warning ?? Colors.deepOrange),
                          ),
                          title: Text(
                            customer?.name ?? 'Unknown Customer',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Row(
                              children: [
                                StatusBadge(
                                  label: entry.status == LedgerStatus.settled
                                      ? 'Settled'
                                      : isOverdue
                                          ? 'Overdue'
                                          : 'Active',
                                  icon: entry.status == LedgerStatus.settled
                                      ? Icons.check_circle_outline
                                      : isOverdue
                                          ? Icons.warning_amber_rounded
                                          : Icons.timelapse,
                                  color: entry.status == LedgerStatus.settled
                                      ? (semantic?.success ?? Colors.green)
                                      : isOverdue
                                          ? (semantic?.error ?? Colors.red)
                                          : Theme.of(context)
                                              .colorScheme
                                              .primary,
                                ),
                              ],
                            ),
                          ),
                          trailing: MoneyText(
                            AppFormatters.currency(entry.principalAmount),
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.fromLTRB(16, 0, 16, 14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  const Divider(),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('Book: ${entry.bookName}'),
                                      Text(
                                        'Start: ${AppFormatters.date(entry.startDate)}',
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Outstanding: ${AppFormatters.currency(summary.finalSettlementAmount)}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      if (entry.expectedSettlementDate != null)
                                        Text(
                                          'Due: ${AppFormatters.date(entry.expectedSettlementDate!)}',
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: FilledButton.tonalIcon(
                                          onPressed: () => context
                                              .go('/ledger/entry/${entry.id}'),
                                          icon: const Icon(Icons.open_in_new),
                                          label: const Text('View & Settle'),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      IconButton.outlined(
                                        tooltip: 'Delete Entry',
                                        icon: const Icon(Icons.delete_outline),
                                        onPressed: () async {
                                          final confirmed =
                                              await showDialog<bool>(
                                            context: context,
                                            builder: (dialogContext) =>
                                                AlertDialog(
                                              title:
                                                  const Text('Delete Entry?'),
                                              content: const Text(
                                                'This will delete this ledger entry and all its recorded payments.',
                                              ),
                                              actions: [
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.of(dialogContext)
                                                          .pop(false),
                                                  child: const Text('Cancel'),
                                                ),
                                                FilledButton(
                                                  onPressed: () =>
                                                      Navigator.of(dialogContext)
                                                          .pop(true),
                                                  child: const Text('Delete'),
                                                ),
                                              ],
                                            ),
                                          );
                                          if (confirmed == true) {
                                            await notifier
                                                .deleteEntry(entry.id);
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildCustomersTab(
    BuildContext context,
    LedgerState state,
    LedgerNotifier notifier,
  ) {
    final filtered = state.customers.where((c) {
      if (_searchQuery.isEmpty) return true;
      return c.name.toLowerCase().contains(_searchQuery) ||
          c.phone.toLowerCase().contains(_searchQuery);
    }).toList();

    if (filtered.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'No customers yet. Tap "+ Add Customer" to create a contact.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final customer = filtered[index];
        final count =
            state.entries.where((e) => e.customerId == customer.id).length;
        return Card(
          child: ListTile(
            onTap: () => context.go('/ledger/customer/${customer.id}'),
            leading: CircleAvatar(
              child: Text(
                customer.name.isNotEmpty
                    ? customer.name[0].toUpperCase()
                    : '?',
              ),
            ),
            title: Text(customer.name),
            subtitle: Text(
              '${customer.phone.isEmpty ? "No phone" : customer.phone} • $count entries',
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () async {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    title: const Text('Delete Customer?'),
                    content: Text(
                      'Are you sure you want to delete ${customer.name}?',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () =>
                            Navigator.of(dialogContext).pop(false),
                        child: const Text('Cancel'),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.of(dialogContext).pop(true),
                        child: const Text('Delete'),
                      ),
                    ],
                  ),
                );
                if (confirmed != true) return;
                final deleted = await notifier.deleteCustomer(customer.id);
                if (!deleted && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Cannot delete customer with existing ledger entries.',
                      ),
                    ),
                  );
                }
              },
            ),
          ),
        );
      },
    );
  }

  Future<Customer?> _showAddCustomerDialog(
    BuildContext context,
    LedgerNotifier notifier,
  ) async {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final addressController = TextEditingController();
    final notesController = TextEditingController();
    Customer? created;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('New Customer'),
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
                decoration:
                    const InputDecoration(labelText: 'Address (optional)'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: notesController,
                decoration:
                    const InputDecoration(labelText: 'Notes (optional)'),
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
              created = await notifier.addCustomer(
                name: nameController.text,
                phone: phoneController.text,
                address: addressController.text,
                notes: notesController.text,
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
    return created;
  }

  Future<void> _showAddEntryDialog(
    BuildContext context,
    LedgerState state,
    LedgerNotifier notifier,
  ) async {
    var customers = state.customers;
    if (customers.isEmpty) {
      final created = await _showAddCustomerDialog(context, notifier);
      if (created == null || !context.mounted) return;
      customers = [created];
    }

    var selectedCustomerId = customers.first.id;
    var direction = LedgerDirection.given;
    var rateUnit = RateUnit.per100PerMonth;
    var interestType = InterestType.villageVaddi;
    var startDate = DateTime.now();
    DateTime? expectedSettlementDate;
    final principalController = TextEditingController();
    final rateController = TextEditingController(text: '2');
    final bookController = TextEditingController(text: 'Personal');
    final notesController = TextEditingController();

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('New Ledger Entry'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SegmentedButton<LedgerDirection>(
                  segments: const [
                    ButtonSegment(
                      value: LedgerDirection.given,
                      label: Text('Given'),
                    ),
                    ButtonSegment(
                      value: LedgerDirection.taken,
                      label: Text('Taken'),
                    ),
                  ],
                  selected: {direction},
                  onSelectionChanged: (v) =>
                      setState(() => direction = v.first),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: selectedCustomerId,
                  decoration: const InputDecoration(labelText: 'Customer'),
                  items: [
                    for (final c in customers)
                      DropdownMenuItem(value: c.id, child: Text(c.name)),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => selectedCustomerId = v);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: principalController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^\d*\.?\d{0,2}'),
                    ),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Principal Amount (₹)',
                    prefixText: '₹ ',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: rateController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(labelText: 'Rate'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: DropdownButtonFormField<RateUnit>(
                        initialValue: rateUnit,
                        decoration: const InputDecoration(labelText: 'Unit'),
                        items: const [
                          DropdownMenuItem(
                            value: RateUnit.per100PerMonth,
                            child: Text('₹/₹100/mo'),
                          ),
                          DropdownMenuItem(
                            value: RateUnit.annualPercentage,
                            child: Text('% p.a.'),
                          ),
                        ],
                        onChanged: (v) {
                          if (v != null) setState(() => rateUnit = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<InterestType>(
                  initialValue: interestType,
                  decoration: const InputDecoration(labelText: 'Interest Type'),
                  items: const [
                    DropdownMenuItem(
                      value: InterestType.villageVaddi,
                      child: Text('Village Vaddi'),
                    ),
                    DropdownMenuItem(
                      value: InterestType.simple,
                      child: Text('Simple Interest'),
                    ),
                    DropdownMenuItem(
                      value: InterestType.compound,
                      child: Text('Compound Interest'),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => interestType = v);
                  },
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: startDate,
                      firstDate: DateTime(1990),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) setState(() => startDate = picked);
                  },
                  icon: const Icon(Icons.calendar_today, size: 18),
                  label: Text('Start: ${AppFormatters.date(startDate)}'),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate:
                          expectedSettlementDate ??
                          startDate.add(const Duration(days: 30)),
                      firstDate: startDate,
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      setState(() => expectedSettlementDate = picked);
                    }
                  },
                  icon: const Icon(Icons.notifications_outlined, size: 18),
                  label: Text(
                    expectedSettlementDate == null
                        ? 'Due Date (optional)'
                        : 'Due: ${AppFormatters.date(expectedSettlementDate!)}',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: bookController,
                  decoration: const InputDecoration(
                    labelText: 'Ledger Book (e.g. Personal, Business)',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: notesController,
                  decoration:
                      const InputDecoration(labelText: 'Notes (optional)'),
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
                final principal =
                    Decimal.tryParse(principalController.text.trim());
                final rate = Decimal.tryParse(rateController.text.trim());
                if (principal == null ||
                    principal <= Decimal.zero ||
                    rate == null ||
                    rate < Decimal.zero) {
                  return;
                }
                await notifier.addEntry(
                  customerId: selectedCustomerId,
                  direction: direction,
                  principalAmount: principal,
                  rate: rate,
                  rateUnit: rateUnit,
                  interestType: interestType,
                  startDate: startDate,
                  expectedSettlementDate: expectedSettlementDate,
                  bookName: bookController.text,
                  notes: notesController.text,
                );
                if (dialogContext.mounted) {
                  Navigator.of(dialogContext).pop();
                }
              },
              child: const Text('Save Entry'),
            ),
          ],
        ),
      ),
    );
  }
}
