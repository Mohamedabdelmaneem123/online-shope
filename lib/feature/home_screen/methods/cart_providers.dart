import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Carts/model/cart_item.dart';

class CartProvider extends ChangeNotifier {
  List<CartItem> _items = [];

  List<CartItem> get items => _items;

  double get totalPrice =>
      _items.fold(0, (sum, item) => sum + (item.price * item.quantity));

  // إضافة منتج للكارت
  void addItem(CartItem item) {
    final index = _items.indexWhere((element) => element.id == item.id);
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(item);
    }
    saveCartToPrefs(); // ✅ حفظ بعد الإضافة
    notifyListeners();
  }

  // إزالة منتج
  void removeItem(int id) {
    _items.removeWhere((item) => item.id == id);
    saveCartToPrefs(); // ✅ حفظ بعد المسح
    notifyListeners();
  }

  // مسح الكارت
  void clearCart() {
    _items.clear();
    saveCartToPrefs();
    notifyListeners();
  }

  // تحميل البيانات من SharedPreferences
  Future<void> loadCartFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final String? cartData = prefs.getString('cart_items');
    if (cartData != null) {
      final List decoded = jsonDecode(cartData);
      _items = decoded.map((e) => CartItem.fromJson(e)).toList();
      notifyListeners();
    }
  }

  // حفظ البيانات في SharedPreferences
  Future<void> saveCartToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final String cartData =
    jsonEncode(_items.map((e) => e.toJson()).toList());
    await prefs.setString('cart_items', cartData);
  }
  void increaseQuantity(int id) {
    var index = _items.indexWhere((item) => item.id == id);
    if (index >= 0) {
      _items[index].quantity += 1;
      saveCartToPrefs();
      notifyListeners();
    }
  }

  void decreaseQuantity(int id) {
    var index = _items.indexWhere((item) => item.id == id);
    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity -= 1;
      } else {
        _items.removeAt(index);
      }
      saveCartToPrefs();
      notifyListeners();
    }
  }

}
