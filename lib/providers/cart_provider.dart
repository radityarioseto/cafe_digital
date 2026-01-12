import 'package:flutter/material.dart';
import '../models/menu_model.dart';

class CartProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _cart = [];

  List<Map<String, dynamic>> get cart => _cart;

  void add(MenuModel item) {
    final index = _cart.indexWhere((e) => e['item'].name == item.name);
    if (index >= 0) {
      _cart[index]['qty']++;
    } else {
      _cart.add({'item': item, 'qty': 1});
    }
    notifyListeners();
  }

  void increase(int i) {
    _cart[i]['qty']++;
    notifyListeners();
  }

  void decrease(int i) {
    if (_cart[i]['qty'] > 1) {
      _cart[i]['qty']--;
    } else {
      _cart.removeAt(i);
    }
    notifyListeners();
  }

  void removeAt(int i) {
    _cart.removeAt(i);
    notifyListeners();
  }

  void clear() {
    _cart.clear();
    notifyListeners();
  }

  int get total =>
      _cart.fold(0, (t, e) => t + (e['item'].price * e['qty'] as int));
}
