import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/amiibo.dart';

class FavoriteService {
  static const String key = "favorites";

  static Future<List<Amiibo>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(key);

    if (jsonString == null) return [];
    List data = jsonDecode(jsonString);
    return data.map((e) => Amiibo.fromJson(e)).toList();
  }

  static Future<void> addFavorite(Amiibo item) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();

    favorites.add(item);
    prefs.setString(key, jsonEncode(favorites.map((e) => e.toJson()).toList()));
  }

  static Future<void> removeFavorite(Amiibo item) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();

    favorites.removeWhere((e) => e.head == item.head);
    prefs.setString(key, jsonEncode(favorites.map((e) => e.toJson()).toList()));
  }
}
