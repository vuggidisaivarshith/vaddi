import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vaddi_pro/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:vaddi_pro/domain/models/interest_models.dart';
import 'package:vaddi_pro/ui/core/theme/app_theme.dart';
import 'package:vaddi_pro/ui/core/utils/formatters.dart';
import 'package:vaddi_pro/ui/features/ledger/view_models/ledger_view_model.dart';
import '../view_models/calculator_view_model.dart';

class CalculatorView extends ConsumerStatefulWidget {
  const CalculatorView({super.key});

  @override
  ConsumerState<CalculatorView> createState() => _CalculatorViewState();
}

class _CalculatorViewState extends ConsumerState<CalculatorView> {
  late final TextEditingController _principalController;
  late final TextEditingController _rateController;
  static final _currencyFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 2,
  );
  static final _dateFormat = DateFormat('dd MMM yyyy');

  @override
  void initState() {
    super.initState();
    final initial = ref.read(calculatorProvider);
    _principalController = TextEditingController(text: initial.principalText);
    _rateController = TextEditingController(text: initial.rateText);
  }

  @override
  void dispose() {
    _principalController.dispose();
    _rateController.dispose();
    super.dispose();
  }

  Future<void> _pickDate({
    required DateTime initialDate,
    required ValueChanged<DateTime> onSelected,
  }) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1990),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      onSelected(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(calculatorProvider);
    final notifier = ref.read(calculatorProvider.notifier);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.calculatorTitle),
        actions: [
          IconButton(
            tooltip: l10n.savedCalculations,
            icon: const Icon(Icons.bookmarks_outlined),
            onPressed: () => _showSavedCalculations(context),
          ),
          TextButton.icon(
            onPressed: () {
              _principalController.clear();
              _rateController.clear();
              notifier.reset();
            },
            icon: const Icon(Icons.refresh),
            label: Text(l10n.reset),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 800;
            final form = _buildForm(context, l10n, state, notifier);
            final summary = _buildResultCard(context, l10n, state, theme);

            if (isWide) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: form),
                    const SizedBox(width: 24),
                    Expanded(flex: 2, child: summary),
                  ],
                ),
              );
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  form,
                  const SizedBox(height: 16),
                  summary,
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildForm(
    BuildContext context,
    AppLocalizations l10n,
    CalculatorState state,
    CalculatorNotifier notifier,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.interestType,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 8),
            SegmentedButton<InterestType>(
              segments: [
                ButtonSegment(
                  value: InterestType.villageVaddi,
                  label: Text(l10n.typeVillageVaddi),
                ),
                ButtonSegment(
                  value: InterestType.simple,
                  label: Text(l10n.typeSimple),
                ),
                ButtonSegment(
                  value: InterestType.compound,
                  label: Text(l10n.typeCompound),
                ),
              ],
              selected: {state.interestType},
              onSelectionChanged: (selection) {
                notifier.updateInterestType(selection.first);
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _principalController,
              style: Theme.of(context).textTheme.headlineSmall?.merge(
                    AppTheme.tabularNumericStyle,
                  ).copyWith(fontWeight: FontWeight.bold),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
              ],
              decoration: InputDecoration(
                labelText: l10n.principalAmount,
                prefixText: '₹ ',
              ),
              onChanged: notifier.updatePrincipal,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _rateController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'^\d*\.?\d{0,4}'),
                      ),
                    ],
                    decoration: InputDecoration(
                      labelText: l10n.interestRate,
                    ),
                    onChanged: notifier.updateRate,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<RateUnit>(
                    initialValue: state.rateUnit,
                    decoration: InputDecoration(labelText: l10n.rateUnit),
                    items: [
                      DropdownMenuItem(
                        value: RateUnit.per100PerMonth,
                        child: Text(l10n.ratePer100Month),
                      ),
                      DropdownMenuItem(
                        value: RateUnit.monthlyPercentage,
                        child: Text(l10n.rateMonthlyPercent),
                      ),
                      DropdownMenuItem(
                        value: RateUnit.annualPercentage,
                        child: Text(l10n.rateAnnualPercent),
                      ),
                    ],
                    onChanged: (unit) {
                      if (unit != null) notifier.updateRateUnit(unit);
                    },
                  ),
                ),
              ],
            ),
            if (state.interestType == InterestType.compound) ...[
              const SizedBox(height: 16),
              DropdownButtonFormField<CompoundingFrequency>(
                initialValue: state.compoundingFrequency,
                decoration: InputDecoration(
                  labelText: l10n.compoundingFrequency,
                ),
                items: [
                  DropdownMenuItem(
                    value: CompoundingFrequency.monthly,
                    child: Text(l10n.freqMonthly),
                  ),
                  DropdownMenuItem(
                    value: CompoundingFrequency.quarterly,
                    child: Text(l10n.freqQuarterly),
                  ),
                  DropdownMenuItem(
                    value: CompoundingFrequency.halfYearly,
                    child: Text(l10n.freqHalfYearly),
                  ),
                  DropdownMenuItem(
                    value: CompoundingFrequency.yearly,
                    child: Text(l10n.freqYearly),
                  ),
                ],
                onChanged: (freq) {
                  if (freq != null) notifier.updateCompoundingFrequency(freq);
                },
              ),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickDate(
                      initialDate: state.startDate,
                      onSelected: notifier.updateStartDate,
                    ),
                    icon: const Icon(Icons.calendar_today, size: 18),
                    label: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.startDate,
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                        Text(_dateFormat.format(state.startDate)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickDate(
                      initialDate: state.endDate,
                      onSelected: notifier.updateEndDate,
                    ),
                    icon: const Icon(Icons.event, size: 18),
                    label: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.endDate,
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                        Text(_dateFormat.format(state.endDate)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            if (state.error != CalculatorError.none) ...[
              const SizedBox(height: 12),
              Text(
                state.error == CalculatorError.invalidDate
                    ? l10n.invalidDateError
                    : l10n.invalidInputError,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.error,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () {
                HapticFeedback.lightImpact();
                notifier.calculateNow();
              },
              icon: const Icon(Icons.calculate_outlined),
              label: Text(l10n.calculate),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard(
    BuildContext context,
    AppLocalizations l10n,
    CalculatorState state,
    ThemeData theme,
  ) {
    final result = state.result;
    if (result == null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Icon(
                Icons.calculate_outlined,
                size: 40,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: 12),
              Text(
                l10n.resultSummary,
                style: theme.textTheme.titleMedium,
              ),
            ],
          ),
        ),
      );
    }

    String formatDecimal(dynamic d) =>
        _currencyFormat.format(double.parse(d.toString()));

    final breakdown = result.dateBreakdown;

    return Card(
      color: theme.colorScheme.primaryContainer.withValues(alpha: 0.35),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.resultSummary,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(height: 24),
            _ResultRow(
              label: l10n.durationLabel,
              value:
                  '${breakdown.years}y ${breakdown.months}m ${breakdown.days}d (${breakdown.totalDays}d)',
            ),
            const SizedBox(height: 8),
            _ResultRow(
              label: l10n.effectiveRateLabel,
              value:
                  '${result.effectiveMonthlyRatePercent}% / mo (${result.effectiveAnnualRatePercent}% p.a.)',
            ),
            const SizedBox(height: 8),
            _ResultRow(
              label: l10n.principalLabel,
              value: formatDecimal(result.principal),
            ),
            const SizedBox(height: 8),
            _ResultRow(
              label: l10n.interestAmountLabel,
              value: formatDecimal(result.interestAmount),
              valueColor: theme.colorScheme.primary,
            ),
            const Divider(height: 24),
            _ResultRow(
              label: l10n.totalPayableLabel,
              value: formatDecimal(result.totalPayable),
              isHighlighted: true,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => _saveCurrentCalculation(context, state),
                    icon: const Icon(Icons.bookmark_add_outlined),
                    label: Text(l10n.saveCalculation),
                  ),
                ),
                const SizedBox(width: 10),
                OutlinedButton.icon(
                  onPressed: () async {
                    final msg =
                        'Vaddi Pro Calculation\n'
                        'Principal: ${formatDecimal(result.principal)}\n'
                        'Duration: ${breakdown.years}y ${breakdown.months}m ${breakdown.days}d\n'
                        'Interest: ${formatDecimal(result.interestAmount)}\n'
                        'Total Payable: ${formatDecimal(result.totalPayable)}';
                    await Share.share(msg, subject: 'Vaddi Pro Calculation');
                  },
                  icon: const Icon(Icons.share_outlined),
                  label: Text(l10n.shareLabel),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveCurrentCalculation(
    BuildContext context,
    CalculatorState state,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final result = state.result;
    final principal = Decimal.tryParse(state.principalText.trim());
    final rate = Decimal.tryParse(state.rateText.trim());
    if (result == null || principal == null || rate == null) return;

    final titleController = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.saveCalculation),
        content: TextField(
          controller: titleController,
          decoration: InputDecoration(
            labelText: l10n.calculationTitleHint,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () async {
              await ref.read(ledgerProvider.notifier).saveCalculation(
                    title: titleController.text,
                    input: InterestCalculationInput(
                      principal: principal,
                      rate: rate,
                      rateUnit: state.rateUnit,
                      interestType: state.interestType,
                      startDate: state.startDate,
                      endDate: state.endDate,
                      compoundingFrequency: state.compoundingFrequency,
                    ),
                    result: result,
                  );
              if (dialogContext.mounted) {
                Navigator.of(dialogContext).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.calculationSaved)),
                );
              }
            },
            child: Text(l10n.save),
          ),
        ],
      ),
    );
  }

  void _showSavedCalculations(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => Consumer(
        builder: (context, ref, _) {
          final saved = ref.watch(ledgerProvider).savedCalculations;
          if (saved.isEmpty) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Center(child: Text(l10n.noSavedCalculations)),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: saved.length,
            itemBuilder: (context, index) {
              final item = saved[index];
              return Card(
                child: ListTile(
                  title: Text(item.title),
                  subtitle: Text(
                    'Principal: ${AppFormatters.currency(item.principal)} | '
                    'Total: ${AppFormatters.currency(item.totalPayable)}',
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => ref
                        .read(ledgerProvider.notifier)
                        .deleteSavedCalculation(item.id),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  const _ResultRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.isHighlighted = false,
  });

  final String label;
  final String value;
  final Color? valueColor;
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            label,
            style: isHighlighted
                ? textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)
                : textTheme.bodyMedium,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          value,
          style: (isHighlighted ? textTheme.titleLarge : textTheme.bodyLarge)
              ?.merge(AppTheme.tabularNumericStyle)
              .copyWith(
                fontWeight: FontWeight.bold,
                color: valueColor,
              ),
        ),
      ],
    );
  }
}
