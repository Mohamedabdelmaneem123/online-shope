import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../shared/notifications/notifications_Page.dart';
import '../../shared/search_app/search.dart';
import '../Carts/model/cart_item.dart';
import '../Model/Reoprisatry.dart';
import '../Model/model.dart';
import '../product/product_page.dart';
import 'methods/cart_providers.dart';

class Home_View extends StatefulWidget {
  const Home_View({super.key});

  @override
  State<Home_View> createState() => _Home_ViewState();
}

class _Home_ViewState extends State<Home_View> {
  final List<String> items = List.generate(20, (index) => 'Product ${index + 1}');
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Product>>(
      future: ApiService.fetchProducts(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(child: Text('No products found'));
        }

        final products = snapshot.data!;
        final searchProvider = Provider.of<SearchProvider>(context, listen: false);

        // نخزن المنتجات أول مرة
        WidgetsBinding.instance.addPostFrameCallback((_) {
          searchProvider.setProducts(products);
        });

        return Consumer<SearchProvider>(
          builder: (BuildContext context, SearchProvider provider, Widget? child) {
            final filteredProducts = provider.filteredProducts;
            return  GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 3 / 4,
            ),
            itemCount: filteredProducts.length,
            itemBuilder: (context, index) {
            final product = filteredProducts[index];

            return InkWell(
            onTap: () {
            Navigator.push(
            context,
            MaterialPageRoute(
            builder: (_) => ProductDetailsPage(product: product),
            ),
            );
            },
            child:  Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Column(
            children: [
            // Product Image
            Container(
            height: 100,
            width: double.infinity,
            decoration: BoxDecoration(
            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: Image.network(product.image, fit: BoxFit.contain),
            ),
            SizedBox(height: 10),
            Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
            product.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            ),
            SizedBox(height: 5),
            Text('\$${product.price}', style: TextStyle(color: Colors.green)),
            Spacer(),
            Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: ElevatedButton(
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
                padding: const EdgeInsetsDirectional.all(20),
                backgroundColor: Colors.lightGreen[200],

              ),
            );
            },
            child: const Text('Add'),
            ),
            )
            ],
            ),
            ),
            );
            },
            );

          },
        );
      },
    );
  }
}
