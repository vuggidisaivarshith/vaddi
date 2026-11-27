import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vaddi_pro/domain/models/ledger_models.dart';
import 'package:vaddi_pro/domain/services/reminder_service.dart';
import 'package:vaddi_pro/l10n/app_localizations.dart';
import 'package:vaddi_pro/ui/core/providers/app_settings_provider.dart';
import 'package:vaddi_pro/ui/core/theme/app_theme.dart';
import 'package:vaddi_pro/ui/core/utils/formatters.dart';
import 'package:vaddi_pro/ui/core/widgets/fintech_widgets.dart';
import 'package:vaddi_pro/ui/features/ledger/view_models/ledger_view_model.dart';

class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  static const _reminderService = ReminderService();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final semantic = theme.extension<AppSemanticColors>();
    final settings = ref.watch(appSettingsProvider);
    final settingsNotifier = ref.read(appSettingsProvider.notifier);
    final ledgerState = ref.watch(ledgerProvider);
    final notifier = ref.read(ledgerProvider.notifier);

    final totals = notifier.computeDashboardTotals();
    final recentEntries = ledgerState.entries.take(5).toList();
    final recentCustomers = ledgerState.customers.take(6).toList();
    final reminders =
        _reminderService.buildReminders(entries: ledgerState.entries).take(3).toList();
    final hide = settings.hideAmounts;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text(
              l10n.appTitle,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 10),
            const OfflineBadge(),
          ],
        ),
        actions: [
          IconButton(
            tooltip: hide ? 'Show amounts' : 'Hide amounts',
            icon: Icon(
              hide ? Icons.visibility_off_outlined : Icons.visibility_outlined,
            ),
            onPressed: () => settingsNotifier.toggleHideAmounts(),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.dashboardTitle,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: MediaQuery.sizeOf(context).width >= 700 ? 4 : 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.55,
                children: [
                  _SummaryCard(
                    title: l10n.totalMoneyLent,
                    amount: AppFormatters.currency(totals.lentOutstanding),
                    hide: hide,
                    icon: Icons.arrow_upward_rounded,
                    accentColor: theme.colorScheme.primary,
                  ),
                  _SummaryCard(
                    title: l10n.totalMoneyBorrowed,
                    amount: AppFormatters.currency(totals.borrowedOutstanding),
                    hide: hide,
                    icon: Icons.arrow_downward_rounded,
                    accentColor: semantic?.warning ?? Colors.deepOrange,
                  ),
                  _SummaryCard(
                    title: l10n.interestReceivable,
                    amount: AppFormatters.currency(totals.interestReceivable),
                    hide: hide,
                    icon: Icons.trending_up_rounded,
                    accentColor: semantic?.success ?? Colors.green,
                  ),
                  _SummaryCard(
                    title: l10n.interestPayable,
                    amount: AppFormatters.currency(totals.interestPayable),
                    hide: hide,
                    icon: Icons.trending_down_rounded,
                    accentColor: semantic?.error ?? Colors.red,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              FintechCard(
                onTap: () => context.go('/calculator'),
                color: theme.colorScheme.primaryContainer.withValues(alpha: 0.35),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: theme.colorScheme.onPrimary,
                      child: const Icon(Icons.calculate_outlined),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.openCalculator,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${l10n.typeVillageVaddi} • ${l10n.typeSimple} • ${l10n.typeCompound}',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
              ),
              if (recentCustomers.isNotEmpty) ...[
                const SizedBox(height: 20),
                Text(
                  l10n.recentCustomers,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (final c in recentCustomers)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ActionChip(
                            avatar: CircleAvatar(
                              child: Text(
                                c.name.isNotEmpty
                                    ? c.name[0].toUpperCase()
                                    : '?',
                              ),
                            ),
                            label: Text(c.name),
                            onPressed: () =>
                                context.go('/ledger/customer/${c.id}'),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
              if (reminders.isNotEmpty) ...[
                const SizedBox(height: 20),
                Text(
                  l10n.upcomingReminders,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                for (final r in reminders)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: FintechCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      onTap: () => context.go('/ledger/entry/${r.entry.id}'),
                      child: Row(
                        children: [
                          StatusBadge(
                            label: r.urgency == ReminderUrgency.overdue
                                ? l10n.overdueLabel
                                : l10n.dueSoonLabel,
                            icon: r.urgency == ReminderUrgency.overdue
                                ? Icons.warning_amber_rounded
                                : Icons.schedule,
                            color: r.urgency == ReminderUrgency.overdue
                                ? (semantic?.error ?? Colors.red)
                                : (semantic?.warning ?? Colors.orange),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              notifier.customerById(r.entry.customerId)?.name ??
                                  'Customer',
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          MoneyText(
                            AppFormatters.currency(r.entry.principalAmount),
                            hide: hide,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.recentActivity,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () => context.go('/ledger'),
                    child: Text(l10n.navLedger),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (recentEntries.isEmpty)
                FintechCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Icon(
                        Icons.receipt_long_outlined,
                        size: 36,
                        color: theme.colorScheme.outline,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l10n.noTransactionsYet,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                )
              else
                for (final entry in recentEntries)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: FintechCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      onTap: () => context.go('/ledger/entry/${entry.id}'),
                      child: Row(
                        children: [
                          StatusBadge(
                            label: entry.direction == LedgerDirection.given
                                ? l10n.givenLabel
                                : l10n.takenLabel,
                            icon: entry.direction == LedgerDirection.given
                                ? Icons.arrow_upward
                                : Icons.arrow_downward,
                            color: entry.direction == LedgerDirection.given
                                ? theme.colorScheme.primary
                                : (semantic?.warning ?? Colors.deepOrange),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  notifier
                                          .customerById(entry.customerId)
                                          ?.name ??
                                      'Customer',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  AppFormatters.date(entry.startDate),
                                  style: theme.textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          MoneyText(
                            AppFormatters.currency(entry.principalAmount),
                            hide: hide,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.title,
    required this.amount,
    required this.hide,
    required this.icon,
    required this.accentColor,
  });

  final String title;
  final String amount;
  final bool hide;
  final IconData icon;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FintechCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: accentColor),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelMedium,
                ),
              ),
            ],
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: MoneyText(
              amount,
              hide: hide,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
