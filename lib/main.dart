import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:vaddi_pro/l10n/app_localizations.dart';
import 'ui/core/localization/fallback_localizations_delegate.dart';
import 'ui/core/providers/app_settings_provider.dart';
import 'ui/core/router/app_router.dart';
import 'ui/core/theme/app_theme.dart';

void main() {
  usePathUrlStrategy();
  runApp(const ProviderScope(child: VaddiProApp()));
}

class VaddiProApp extends ConsumerWidget {
  const VaddiProApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appSettingsProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Vaddi Pro',
      theme: AppTheme.build(
        preset: settings.themePreset,
        brightness: Brightness.light,
      ),
      darkTheme: AppTheme.build(
        preset: settings.themePreset,
        brightness: Brightness.dark,
      ),
      themeMode: settings.themePreset == AppThemePreset.midnightEmerald
          ? ThemeMode.dark
          : settings.themeMode,
      locale: settings.locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        FallbackMaterialLocalizationsDelegate(),
        GlobalWidgetsLocalizations.delegate,
        FallbackCupertinoLocalizationsDelegate(),
      ],
      supportedLocales: kSupportedAppLocales,
      routerConfig: appRouter,
      builder: (context, child) {
        final content =
            settings.isLocked ? const _PinLockOverlay() : (child ?? const SizedBox.shrink());
        return Directionality(
          textDirection: isRtlLocale(settings.locale)
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: content,
        );
      },
    );
  }
}

class _PinLockOverlay extends ConsumerStatefulWidget {
  const _PinLockOverlay();

  @override
  ConsumerState<_PinLockOverlay> createState() => _PinLockOverlayState();
}

class _PinLockOverlayState extends ConsumerState<_PinLockOverlay> {
  final _pinController = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  void _attemptUnlock(AppLocalizations l10n) {
    final ok = ref
        .read(appSettingsProvider.notifier)
        .unlock(_pinController.text.trim());
    if (!ok) {
      setState(() => _error = l10n.incorrectPin);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.lock_outline, size: 40),
                  const SizedBox(height: 12),
                  Text(
                    l10n.enterPinToUnlock,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _pinController,
                    keyboardType: TextInputType.number,
                    maxLength: 4,
                    obscureText: true,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: l10n.appPinLock,
                      errorText: _error,
                    ),
                    onSubmitted: (_) => _attemptUnlock(l10n),
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => _attemptUnlock(l10n),
                    child: Text(l10n.unlock),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
