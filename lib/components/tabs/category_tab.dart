import 'package:fitness_app/components/product_tile.dart';
import 'package:fitness_app/models/product.dart';
import 'package:flutter/material.dart';

class CategoryTab extends StatelessWidget {
  final List<Product> products;
  final dynamic cardColor;

  const CategoryTab({
    super.key,
    required this.cardColor,
    required this.products
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 4/3
      ),
      itemCount: products.length,
      itemBuilder: (context, index){
        final Product p = products[index];
        return ProductTile(product: p, tileColor: cardColor);
      },
    );
  }
}