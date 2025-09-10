import 'package:e_commerce_app/feature/home_screen/home_view.dart';
import 'package:flutter/material.dart';

import '../../Carts/cart_page.dart';

class NavigationProvider extends ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  final List<Widget> _pages = [
     Home_View(),
    CartScreen(),
    // const Center(child: Text('Home Page', style: TextStyle(fontSize: 24))),
    // const Center(child: Text('cart Page', style: TextStyle(fontSize: 24))),
    const Center(child: Text('settings Page', style: TextStyle(fontSize: 24))),
  ];

  List<Widget> get pages => _pages;

  void onItemTapped(int index) {
    _selectedIndex = index;
    notifyListeners(); // rebuild UI
  }
}