import 'package:flutter/material.dart';
import '../../feature/Model/model.dart';

class NotificationProvider with ChangeNotifier {
  final List<Product> _notifications = [];

  List<Product> get notifications => _notifications;

  void addNotification(Product product) {
    _notifications.add(product);
    notifyListeners();
  }

  void clearNotifications() {
    _notifications.clear();
    notifyListeners();
  }
}
