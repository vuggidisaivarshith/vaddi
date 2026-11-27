import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vaddi_pro/ui/core/localization/fallback_localizations_delegate.dart';
import 'package:vaddi_pro/ui/core/theme/app_theme.dart';

/// Supported locales: English + all 22 Eighth Schedule Indian languages.
final List<Locale> kSupportedAppLocales =
    kAppLocaleOptions.map((opt) => opt.locale).toList(growable: false);

class AppSettingsState {
  const AppSettingsState({
    this.locale = const Locale('en'),
    this.themeMode = ThemeMode.system,
    this.themePreset = AppThemePreset.trustTeal,
    this.hideAmounts = false,
    this.pinCode,
    this.isLocked = false,
  });

  final Locale locale;
  final ThemeMode themeMode;
  final AppThemePreset themePreset;
  final bool hideAmounts;
  final String? pinCode;
  final bool isLocked;

  bool get hasPin => pinCode != null && pinCode!.isNotEmpty;

  AppSettingsState copyWith({
    Locale? locale,
    ThemeMode? themeMode,
    AppThemePreset? themePreset,
    bool? hideAmounts,
    String? pinCode,
    bool clearPin = false,
    bool? isLocked,
  }) {
    return AppSettingsState(
      locale: locale ?? this.locale,
      themeMode: themeMode ?? this.themeMode,
      themePreset: themePreset ?? this.themePreset,
      hideAmounts: hideAmounts ?? this.hideAmounts,
      pinCode: clearPin ? null : (pinCode ?? this.pinCode),
      isLocked: isLocked ?? this.isLocked,
    );
  }
}

class AppSettingsNotifier extends Notifier<AppSettingsState> {
  static const _pinKey = 'vaddi_pro_pin_v1';
  static const _localeKey = 'vaddi_pro_locale_v1';
  static const _themeKey = 'vaddi_pro_theme_v1';
  static const _presetKey = 'vaddi_pro_preset_v1';
  static const _hideAmountsKey = 'vaddi_pro_hide_amounts_v1';

  @override
  AppSettingsState build() {
    Future.microtask(_loadPreferences);
    return const AppSettingsState();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final savedPin = prefs.getString(_pinKey);
    final savedLocale = prefs.getString(_localeKey);
    final savedTheme = prefs.getString(_themeKey);
    final savedPreset = prefs.getString(_presetKey);
    final savedHide = prefs.getBool(_hideAmountsKey);

    state = state.copyWith(
      pinCode: (savedPin != null && savedPin.isNotEmpty) ? savedPin : null,
      isLocked: savedPin != null && savedPin.isNotEmpty,
      locale: savedLocale != null ? Locale(savedLocale) : null,
      themeMode: savedTheme != null
          ? ThemeMode.values.firstWhere(
              (m) => m.name == savedTheme,
              orElse: () => ThemeMode.system,
            )
          : null,
      themePreset: savedPreset != null
          ? AppThemePreset.values.firstWhere(
              (p) => p.name == savedPreset,
              orElse: () => AppThemePreset.trustTeal,
            )
          : null,
      hideAmounts: savedHide,
    );
  }

  Future<void> setLocale(Locale locale) async {
    state = state.copyWith(locale: locale);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localeKey, locale.languageCode);
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    state = state.copyWith(themeMode: themeMode);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, themeMode.name);
  }

  Future<void> setThemePreset(AppThemePreset preset) async {
    state = state.copyWith(themePreset: preset);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_presetKey, preset.name);
  }

  Future<void> toggleHideAmounts() async {
    final next = !state.hideAmounts;
    state = state.copyWith(hideAmounts: next);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hideAmountsKey, next);
  }

  Future<void> setPin(String pin) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_pinKey, pin);
    state = state.copyWith(pinCode: pin, isLocked: false);
  }

  Future<void> clearPin() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_pinKey);
    state = state.copyWith(clearPin: true, isLocked: false);
  }

  bool unlock(String attempt) {
    if (attempt == state.pinCode) {
      state = state.copyWith(isLocked: false);
      return true;
    }
    return false;
  }

  void lock() {
    if (state.hasPin) {
      state = state.copyWith(isLocked: true);
    }
  }
}

final appSettingsProvider =
    NotifierProvider<AppSettingsNotifier, AppSettingsState>(
  AppSettingsNotifier.new,
);
