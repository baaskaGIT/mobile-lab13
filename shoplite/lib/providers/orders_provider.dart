// Лаборатори 5 — Даалгавар D2. Захиалгын түүх (SQLite).

import 'package:flutter/foundation.dart';

import '../data/local/order_dao.dart';
import '../models/order.dart';
import '../models/order_status.dart';

class OrdersProvider extends ChangeNotifier {
  OrdersProvider(this._dao);

  final OrderDao _dao;

  List<Order> _orders = [];
  bool _isLoading = false;

  List<Order> get orders => List.unmodifiable(_orders);
  bool get isLoading => _isLoading;

  /// 5.2 _isLoading = true → notify → _orders = await _dao.getAll() → _isLoading = false → notify.
  Future<void> load() async {
    _isLoading = true;
    notifyListeners();
    _orders = await _dao.getAll();
    _isLoading = false;
    notifyListeners();
  }

  /// 5.2 Захиалгыг хадгалж (_dao.insert), load() дуудаж, id-тай хувилбарыг буцаана (copyWith).
  Future<Order> place(Order order) async {
    final id = await _dao.insert(order);
    await load();
    return order.copyWith(id: id);
  }

  /// 5.2 Зөвхөн status.canCancel үед OrderStatus.cancelled болгоно (_dao.updateStatus), load().
  /// Амжилттай бол true; захиалга байхгүй эсвэл цуцлах боломжгүй бол false.
  Future<bool> cancel(int id) async {
    final order = _orders.where((o) => o.id == id).firstOrNull;
    if (order == null || !order.status.canCancel) return false;
    await _dao.updateStatus(id, OrderStatus.cancelled);
    await load();
    return true;
  }
}
