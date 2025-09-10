import 'package:e_commerce_app/feature/home_screen/methods/functions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
        title: const Text("Online shop",style: TextStyle(fontWeight: FontWeight.bold),),
        actions: [
          Icon(Icons.search),
          SizedBox(width: 25,),
          Icon(Icons.notifications_none),
          SizedBox(width: 25,),
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.remove('token');
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
              );
            },
          )
        ],
      ),
      body: navigationProvider.pages[navigationProvider.selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navigationProvider.selectedIndex,
          onTap: navigationProvider.onItemTapped,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'cart list'),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'settings'),
          ],
        ),
    );
  }
}
