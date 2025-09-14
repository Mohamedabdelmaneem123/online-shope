import 'package:e_commerce_app/feature/Carts/cart_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'notifications_Page.dart';

class NotificationsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final notifProvider = Provider.of<NotificationProvider>(context);

    if (notifProvider.notifications.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text("Notifications")),
        body: Center(child: Text("No notifications")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Notifications"),
        actions: [
          IconButton(
            icon: Icon(Icons.clear_all),
            onPressed: () {
              notifProvider.clearNotifications();
            },
          )
        ],
      ),
      body: ListView.builder(
        itemCount: notifProvider.notifications.length,
        itemBuilder: (context, index) {
          final product = notifProvider.notifications[index];
          return ListTile(
            leading: Image.network(product.image, width: 40, height: 40),
            title: Text(product.title),
            subtitle: Text("\$${product.price}"),
            onTap: () {
              // ✅ نحذف الإشعار أولاً
              notifProvider.notifications.removeAt(index);
              notifProvider.notifyListeners();

              // ✅ بعد كده نفتح صفحة التفاصيل
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CartScreen(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
