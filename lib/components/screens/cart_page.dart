import 'package:fitness_app/components/cart_card.dart';
import 'package:fitness_app/controllers/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<CartController>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: Icon(
          Icons.home, 
          color: Colors.white,
        ),
        actions: [],
      ),
      body: controller.isEmpty ?
      Center(
        child: Text(
          'Tu carrito está vacío',
          style: TextStyle(
            fontSize: 18,
            color: Colors.grey[600]
          )
        ),
      ):
      Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: controller.items.length,
              itemBuilder: (context, index){
                final item = controller.items[index];
                return CartCard(item: item);
              }
            )
          )
        ],
      )
    );
  }
}