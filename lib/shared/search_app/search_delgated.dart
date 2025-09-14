import 'package:e_commerce_app/shared/search_app/search.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../feature/product/product_page.dart';

class ProductSearchDelegate extends SearchDelegate {
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: Icon(Icons.clear),
        onPressed: () {
          query = '';
          Provider.of<SearchProvider>(context, listen: false).search('');
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    Provider.of<SearchProvider>(context, listen: false).search(query);
    return Container(); // مش محتاجينها دلوقتي
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    Provider.of<SearchProvider>(context, listen: false).search(query);

    return Consumer<SearchProvider>(
      builder: (context, provider, child) {
        final results = provider.filteredProducts;

        if (results.isEmpty) {
          return const Center(child: Text("No matching products found......"));
        }

        return ListView.builder(
          itemCount: results.length,
          itemBuilder: (context, index) {
            final product = results[index];

            return ListTile(
              leading: Image.network(product.image, width: 40, height: 40),
              title: Text(product.title),
              subtitle: Text("\$${product.price}"),
              onTap: () {
                // نغلق البحث ونفتح صفحة التفاصيل
                close(context, null);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailsPage(product: product),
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
