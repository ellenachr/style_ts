import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Persists Light/Dark theme mode in Android Keystore via FlutterSecureStorage.
class ThemePrefs {
  static const _storage = FlutterSecureStorage();
  static const _key = 'app_theme_mode';

  /// Loads the saved theme preference. Defaults to true (dark mode).
  static Future<bool> loadThemeMode() async {
    final mode = await _storage.read(key: _key);
    return mode != 'light';
  }

  /// Saves 'dark' or 'light' as an encrypted key-value pair.
  static Future<void> saveThemeMode(bool isDarkMode) async {
    await _storage.write(
      key: _key,
      value: isDarkMode ? 'dark' : 'light',
    );
  }
}