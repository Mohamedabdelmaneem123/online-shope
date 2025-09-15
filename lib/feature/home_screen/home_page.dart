import 'package:e_commerce_app/feature/home_screen/methods/functions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../shared/localization/App_localization.dart';
import '../../shared/notifications/notification_view.dart';
import '../../shared/notifications/notifications_Page.dart';
import '../../shared/search_app/search_delgated.dart';
import '../Carts/cart_page.dart';
import '../login/login_page.dart';

class HomeShop extends StatefulWidget {
  const HomeShop({super.key});

  @override
  State<HomeShop> createState() => _HomeShopState();
}

class _HomeShopState extends State<HomeShop> {
  @override
  Widget build(BuildContext context) {
    final navigationProvider = Provider.of<NavigationProvider>(context);
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text("Online shop",style: TextStyle(fontWeight: FontWeight.bold),),
        actions: [
           IconButton(
      icon: const Icon(Icons.search),
      onPressed: () {
        showSearch(
          context: context,
          delegate: ProductSearchDelegate(),
        );
      },
    ),
          const SizedBox(width: 25,),
          Consumer<NotificationProvider>(
    builder: (context, notifProvider, child) {
    return Stack(
    children: [
    IconButton(
    icon: Icon(Icons.notifications),
    onPressed: () {
    // فتح صفحة الإشعارات
    Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => NotificationsPage()),
    );
    },
    ),
    if (notifProvider.notifications.isNotEmpty)
    Positioned(
    right: 8,
    top: 8,
    child: Container(
    padding: EdgeInsets.all(4),
    decoration: BoxDecoration(
    color: Colors.red,
    shape: BoxShape.circle,
    ),
    child: Text(
    notifProvider.notifications.length.toString(),
    style: TextStyle(color: Colors.white, fontSize: 12),
    ),
    ),
    ),
    ]
    );
    }
          ),
    const SizedBox(width: 25,),
          Consumer<NotificationProvider>(
              builder: (context, notifProvider, child) {
                return Stack(
                    children: [
                      IconButton(
                        icon: Icon(Icons.shopping_cart),
                        onPressed: () {
                          // فتح صفحة الإشعارات
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const CartScreen()),
                          );
                        },
                      ),
                      if (notifProvider.notifications.isNotEmpty)
                        Positioned(
                          right: 8,
                          top: 8,
                          child: Container(
                            padding: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              notifProvider.notifications.length.toString(),
                              style: TextStyle(color: Colors.white, fontSize: 12),
                            ),
                          ),
                        ),
                    ]
                );
              }
          ),


        ],
      ),
      body: navigationProvider.pages[navigationProvider.selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navigationProvider.selectedIndex,
          selectedItemColor: Colors.green,
          elevation: 0,
          selectedFontSize: 20,
          type: BottomNavigationBarType.shifting,
          showUnselectedLabels: true,
          onTap: navigationProvider.onItemTapped,
          items:  [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: AppLocalizations.of(context)!.translate("Home") ?? "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label:AppLocalizations.of(context)!.translate( "cart list")??"cart"),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label:AppLocalizations.of(context)!.translate( "settings")??"settings"),
          ],
        ),
    );
  }
}
