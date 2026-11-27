import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:vaddi_pro/domain/services/export_service.dart';
import 'package:vaddi_pro/l10n/app_localizations.dart';
import 'package:vaddi_pro/ui/core/localization/fallback_localizations_delegate.dart';
import 'package:vaddi_pro/ui/core/providers/app_settings_provider.dart';
import 'package:vaddi_pro/ui/core/theme/app_theme.dart';
import 'package:vaddi_pro/ui/features/ledger/view_models/ledger_view_model.dart';

class ProfileView extends ConsumerWidget {
  const ProfileView({super.key});

  static const _exportService = ExportService();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final settings = ref.watch(appSettingsProvider);
    final notifier = ref.read(appSettingsProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.profileTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.offline_pin_outlined),
              title: Text(l10n.storageModeTitle),
              subtitle: Text(l10n.storageModeSubtitle),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.language),
                  title: Text(l10n.languageSetting),
                  trailing: DropdownButton<Locale>(
                    value: settings.locale,
                    underline: const SizedBox.shrink(),
                    items: [
                      for (final opt in kAppLocaleOptions)
                        DropdownMenuItem(
                          value: opt.locale,
                          child: Text(opt.displayName),
                        ),
                    ],
                    onChanged: (locale) {
                      if (locale != null) notifier.setLocale(locale);
                    },
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.brightness_6_outlined),
                  title: Text(l10n.themeSetting),
                  trailing: DropdownButton<ThemeMode>(
                    value: settings.themeMode,
                    underline: const SizedBox.shrink(),
                    items: [
                      DropdownMenuItem(
                        value: ThemeMode.system,
                        child: Text(l10n.themeSystem),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.light,
                        child: Text(l10n.themeLight),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.dark,
                        child: Text(l10n.themeDark),
                      ),
                    ],
                    onChanged: (mode) {
                      if (mode != null) notifier.setThemeMode(mode);
                    },
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.palette_outlined),
                  title: const Text('Theme Preset'),
                  trailing: DropdownButton<AppThemePreset>(
                    value: settings.themePreset,
                    underline: const SizedBox.shrink(),
                    items: [
                      for (final preset in AppThemePreset.values)
                        DropdownMenuItem(
                          value: preset,
                          child: Text(preset.label),
                        ),
                    ],
                    onChanged: (preset) {
                      if (preset != null) notifier.setThemePreset(preset);
                    },
                  ),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.visibility_off_outlined),
                  title: const Text('Hide Financial Amounts'),
                  value: settings.hideAmounts,
                  onChanged: (_) => notifier.toggleHideAmounts(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.lock_outline),
                  title: Text(l10n.appPinLock),
                  subtitle: Text(
                    settings.hasPin
                        ? l10n.pinEnabledSubtitle
                        : l10n.pinDisabledSubtitle,
                  ),
                  trailing: settings.hasPin
                      ? TextButton(
                          onPressed: () => notifier.clearPin(),
                          child: Text(l10n.disablePin),
                        )
                      : FilledButton.tonal(
                          onPressed: () =>
                              _showSetPinDialog(context, notifier, l10n),
                          child: Text(l10n.setPin),
                        ),
                ),
                if (settings.hasPin) ...[
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.phonelink_lock),
                    title: Text(l10n.lockAppNow),
                    onTap: () => notifier.lock(),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.backup_outlined),
                  title: Text(l10n.exportBackupTitle),
                  subtitle: Text(l10n.exportBackupSubtitle),
                  onTap: () async {
                    final snapshot =
                        ref.read(ledgerProvider.notifier).currentSnapshot();
                    final jsonStr = _exportService.exportBackupJson(snapshot);
                    await Clipboard.setData(ClipboardData(text: jsonStr));
                    await Share.share(jsonStr, subject: 'Vaddi Pro Backup');
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Backup JSON copied & shared.'),
                        ),
                      );
                    }
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.restore_outlined),
                  title: Text(l10n.restoreBackupTitle),
                  subtitle: Text(l10n.restoreBackupSubtitle),
                  onTap: () => _showRestoreDialog(context, ref, l10n),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(
                    Icons.delete_forever_outlined,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  title: Text(
                    'Clear All Local Data',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                  subtitle: const Text(
                    'Delete all customers, entries, payments, logs, and saved calculations',
                  ),
                  onTap: () => _showClearAllDialog(context, ref, l10n),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.privacy_tip_outlined),
              title: Text(l10n.privacyNoticeTitle),
              subtitle: Text(l10n.privacyNoticeSubtitle),
              onTap: () => _showLegalDialog(context, l10n),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showSetPinDialog(
    BuildContext context,
    AppSettingsNotifier notifier,
    AppLocalizations l10n,
  ) async {
    final pinController = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.setPin),
        content: TextField(
          controller: pinController,
          keyboardType: TextInputType.number,
          maxLength: 4,
          obscureText: true,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(labelText: l10n.appPinLock),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () async {
              final pin = pinController.text.trim();
              if (pin.length != 4) return;
              await notifier.setPin(pin);
              if (dialogContext.mounted) {
                Navigator.of(dialogContext).pop();
              }
            },
            child: Text(l10n.save),
          ),
        ],
      ),
    );
  }

  Future<void> _showRestoreDialog(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final controller = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.restoreBackupTitle),
        content: TextField(
          controller: controller,
          maxLines: 6,
          decoration: InputDecoration(
            hintText: l10n.restoreBackupSubtitle,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () async {
              try {
                final snapshot =
                    _exportService.parseBackupJson(controller.text.trim());
                await ref
                    .read(ledgerProvider.notifier)
                    .restoreSnapshot(snapshot);
                if (dialogContext.mounted) {
                  Navigator.of(dialogContext).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Restored ${snapshot.customers.length} customers and '
                        '${snapshot.entries.length} entries.',
                      ),
                    ),
                  );
                }
              } catch (_) {
                if (dialogContext.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Invalid backup JSON format.'),
                    ),
                  );
                }
              }
            },
            child: const Text('Restore'),
          ),
        ],
      ),
    );
  }

  Future<void> _showClearAllDialog(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Clear All Local Data?'),
        content: const Text(
          'This will permanently delete all customers, ledger entries, '
          'payments, audit logs, and saved calculations from this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete All'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(ledgerProvider.notifier).clearAllData();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('All local ledger data cleared.')),
        );
      }
    }
  }

  Future<void> _showLegalDialog(
    BuildContext context,
    AppLocalizations l10n,
  ) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.privacyNoticeTitle),
        content: Text(l10n.privacyNoticeSubtitle),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.close),
          ),
        ],
      ),
    );
  }
}
