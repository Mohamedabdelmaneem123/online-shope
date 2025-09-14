
import 'package:e_commerce_app/feature/Carts/cart_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../shared/notifications/notification_view.dart';
import '../../shared/notifications/notifications_Page.dart';
import '../Carts/model/cart_item.dart';
import '../Model/model.dart';
import '../home_screen/methods/cart_providers.dart';

class ProductDetailsPage extends StatelessWidget {
  final Product product;

  ProductDetailsPage({required this.product});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Center(child: const Text("Details",style: TextStyle(fontWeight: FontWeight.bold),)),
      actions:  [
        Padding(
          padding: EdgeInsets.all(16.0),
          child: Consumer<NotificationProvider>(
              builder: (context, notifProvider, child) {
                return Stack(
                    children: [
                      IconButton(
                        icon: Icon(Icons.shopping_cart),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) =>  NotificationsPage()),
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

        )
      ],),
      
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: 260,
                width: double.infinity, // take full width
                 // ✅ Set background color here
                child: Image.network(
                  product.image,
                   fit: BoxFit.contain, // keep aspect ratio
                ),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),color: Colors.green,),
              ),
            ),

            SizedBox(height: 20),
            Text(product.title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("\$${product.price}", style: TextStyle(fontSize: 21, color: Colors.green, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text(
              product.description,
              maxLines: 5,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),
            Spacer(),
            ElevatedButton(
              style: const ButtonStyle(backgroundColor: MaterialStatePropertyAll(Colors.red)),
              onPressed: () {
                Provider.of<CartProvider>(context, listen: false).addItem(
                  CartItem(
                    id: product.id,
                    title: product.title,
                    price: product.price,
                    quantity: 1,
                    image: product.image,
                  ),
                );
                Provider.of<NotificationProvider>(context, listen: false)
                    .addNotification(product);
                ScaffoldMessenger.of(context).showSnackBar(

                  SnackBar(content: Text('${product.title} added to cart'),
                      shape:BeveledRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    padding: EdgeInsetsDirectional.all(20),
                    backgroundColor: Colors.lightGreen[200],

                  ),
                );
              },
              child: Center(child: Text('Add to Cart',style: TextStyle(color: Colors.white),)),
            ),
          ],
        ),
      ),
    );
  }
}
