import 'package:shared_preferences/shared_preferences.dart';
import 'package:vaddi_pro/data/services/key_value_store.dart';

/// Offline-first storage backed by [SharedPreferences] (Android, iOS, and Web).
class SharedPreferencesStore implements KeyValueStore {
  SharedPreferencesStore({SharedPreferences? prefs}) : _prefs = prefs;

  SharedPreferences? _prefs;

  Future<SharedPreferences> get _instance async =>
      _prefs ??= await SharedPreferences.getInstance();

  @override
  Future<String?> getString(String key) async {
    final prefs = await _instance;
    return prefs.getString(key);
  }

  @override
  Future<void> setString(String key, String value) async {
    final prefs = await _instance;
    await prefs.setString(key, value);
  }

  @override
  Future<void> remove(String key) async {
    final prefs = await _instance;
    await prefs.remove(key);
  }
}
