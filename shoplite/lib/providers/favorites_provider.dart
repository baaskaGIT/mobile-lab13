// Лаборатори 5 — Даалгавар C1. Дуртай барааг shared_preferences-д хадгалах.
// (Лаб 3–4-ийн FavoritesProvider-ийг энэ файлаар солино.)

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/product.dart';

/// Дуртай бараа. Product-ийг бүтнээр нь (toJson) shared_preferences-д
/// хадгалдаг тул сүлжээгүй үед ч жагсаалт харагдана.
class FavoritesProvider extends ChangeNotifier {
  FavoritesProvider([this._prefs]) {
    for (final raw in _prefs?.getStringList(storageKey) ?? const <String>[]) {
      final product = Product.fromJson(jsonDecode(raw) as Map<String, dynamic>);
      _items[product.id] = product;
    }
  }

  static const storageKey = 'favorites';

  final SharedPreferences? _prefs;
  final Map<int, Product> _items = {};

  List<Product> get items => List.unmodifiable(_items.values);
  int get count => _items.length;

  bool isFavorite(int productId) => _items.containsKey(productId);

  void toggle(Product product) {
    if (_items.remove(product.id) == null) {
      _items[product.id] = product;
    }
    notifyListeners();
    _prefs?.setStringList(storageKey, [for (final p in _items.values) jsonEncode(p.toJson())]);
  }
}
