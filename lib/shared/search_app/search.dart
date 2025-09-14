import 'package:flutter/material.dart';
import '../../feature/Model/model.dart';

class SearchProvider with ChangeNotifier {
  List<Product> _allProducts = [];
  List<Product> _filteredProducts = [];

  List<Product> get filteredProducts => _filteredProducts;

  /// تخزين المنتجات كلها مرة واحدة
  void setProducts(List<Product> products) {
    _allProducts = products;
    _filteredProducts = products;
    notifyListeners();
  }

  /// فلترة حسب كلمة البحث
  void search(String query) {
    if (query.isEmpty) {
      _filteredProducts = _allProducts;
    } else {
      _filteredProducts = _allProducts
          .where((product) =>
          product.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }
}
