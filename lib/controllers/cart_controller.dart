import 'package:fitness_app/models/product.dart';
import 'package:flutter/material.dart';

class CartItem {
  final Product product;
  int quantity = 0;

  CartItem({
    required this.product
  });

  void addMore(){
    quantity++;
  }
  
  void quitOne(){
    if(quantity <= 0) return;
    quantity--;
  }
}

class CartController extends ChangeNotifier {
  //Store products
  final List<CartItem> _cartList = [];
  
  CartController();

  bool get isEmpty => _cartList.isEmpty;

  List<CartItem> get items => _cartList;

  int get totalItems {
    return _cartList.fold(0, (total, item) => total + item.quantity);
  }

  int getTotalPrice(){
    int total = 0;
    for (var item in _cartList){
      total+= int.parse(item.product.price) * item.quantity;
    }
    return total;
  }

  void add(Product product){
    for(var item in _cartList){
      if(item.product.name == product.name){
        item.quantity++;
        notifyListeners();
        return;
      }
    }
    _cartList.add(CartItem(product: product));
    notifyListeners();
  }

  void remove(CartItem reqItem){
    for(var item in _cartList){
      if(item.product.name == reqItem.product.name){
        _cartList.remove(item);
        notifyListeners();
        return;
      }
    }
  }
}