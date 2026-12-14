import 'package:shared_preferences/shared_preferences.dart';
class FavoritesStorage {
  static const _key='favorite_meal_ids';
  Future<Set<String>> load() async { final p=await SharedPreferences.getInstance(); return (p.getStringList(_key) ?? <String>[]).toSet(); }
  Future<void> save(Set<String> ids) async { final p=await SharedPreferences.getInstance(); await p.setStringList(_key,ids.toList()); }
}
