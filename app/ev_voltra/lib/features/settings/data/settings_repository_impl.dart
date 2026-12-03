import 'package:shared_preferences/shared_preferences.dart';

import '../domain/entities/app_settings.dart';
import '../domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._prefs);
  final SharedPreferences _prefs;

  @override
  AppSettings load() {
    const d = AppSettings();
    return AppSettings(
      alertsEnabled: _prefs.getBool('alerts') ?? d.alertsEnabled,
      sound: _prefs.getBool('sound') ?? d.sound,
      vibration: _prefs.getBool('vibration') ?? d.vibration,
      fahrenheit: _prefs.getBool('fahrenheit') ?? d.fahrenheit,
      simulate: _prefs.getBool('simulate') ?? d.simulate,
      themeMode: AppThemeMode.values.firstWhere(
        (e) => e.name == _prefs.getString('theme'),
        orElse: () => d.themeMode,
      ),
      serverAddress: _prefs.getString('server') ?? d.serverAddress,
    );
  }

  @override
  Future<void> save(AppSettings s) async {
    await _prefs.setBool('alerts', s.alertsEnabled);
    await _prefs.setBool('sound', s.sound);
    await _prefs.setBool('vibration', s.vibration);
    await _prefs.setBool('fahrenheit', s.fahrenheit);
    await _prefs.setBool('simulate', s.simulate);
    await _prefs.setString('theme', s.themeMode.name);
    await _prefs.setString('server', s.serverAddress);
  }
}
