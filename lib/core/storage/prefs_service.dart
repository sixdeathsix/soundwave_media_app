import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in ProviderScope',
  ),
);

class PrefsService {
  PrefsService(this._prefs);

  static const _lastEmailKey = 'soundwave_last_email';
  static const _userIdKey = 'soundwave_user_id';
  static const _userNameKey = 'soundwave_user_name';
  static const _userArtistNameKey = 'soundwave_user_artist_name';
  static const _userEmailKey = 'soundwave_user_email';

  final SharedPreferences _prefs;

  Future<void> saveLastEmail(String email) async {
    await _prefs.setString(_lastEmailKey, email);
  }

  String? getLastEmail() {
    return _prefs.getString(_lastEmailKey);
  }

  Future<void> saveUserProfile({
    required String id,
    required String name,
    required String artistName,
    required String email,
  }) async {
    await Future.wait([
      _prefs.setString(_userIdKey, id),
      _prefs.setString(_userNameKey, name),
      _prefs.setString(_userArtistNameKey, artistName),
      _prefs.setString(_userEmailKey, email),
      _prefs.setString(_lastEmailKey, email),
    ]);
  }

  ({String id, String name, String artistName, String email})? getUserProfile() {
    final id = _prefs.getString(_userIdKey);
    final name = _prefs.getString(_userNameKey);
    final artistName = _prefs.getString(_userArtistNameKey);
    final email = _prefs.getString(_userEmailKey);

    if (id == null || name == null || email == null) {
      return null;
    }

    return (
      id: id,
      name: name,
      artistName: artistName ?? name,
      email: email,
    );
  }

  Future<void> clearUserProfile() async {
    await Future.wait([
      _prefs.remove(_userIdKey),
      _prefs.remove(_userNameKey),
      _prefs.remove(_userArtistNameKey),
      _prefs.remove(_userEmailKey),
    ]);
  }
}

final prefsServiceProvider = Provider<PrefsService>(
  (ref) => PrefsService(ref.watch(sharedPreferencesProvider)),
);
