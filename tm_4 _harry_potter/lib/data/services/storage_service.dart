import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  final SharedPreferencesAsync asyncPrefs = SharedPreferencesAsync();

  saveDarkMode(bool darkMode) async {
    asyncPrefs.setBool("darkMode", darkMode);
  }

  Future<bool> getDarkMode() async {
    return await asyncPrefs.getBool("darkMode") ?? false;
  }

}
