// Day 5 — local persistence with SharedPreferences. Items are JSON-encoded
// into a single string list so they survive an app restart.

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/item.dart';

class ItemStorageService {
  static const _key = 'items';

  Future<List<Item>> loadItems() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(_key) ?? [];
    return stored.map((s) => Item.fromJson(jsonDecode(s))).toList();
  }

  Future<void> saveItems(List<Item> items) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = items.map((item) => jsonEncode(item.toJson())).toList();
    await prefs.setStringList(_key, encoded);
  }
}
