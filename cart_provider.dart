import 'package:flutter/material.dart';
import '../models/cart_item.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  void addItem(String name, int price, String image) {
    final index = _items.indexWhere((item) => item.name == name);
    if (index >= 0) {
      _items[index] = _items[index].copyWith(
        quantity: _items[index].quantity + 1,
      );
    } else {
      _items.add(CartItem(name: name, price: price, quantity: 1, image: image));
    }
    notifyListeners();
  }

  void removeItem(String name) {
    _items.removeWhere((item) => item.name == name);
    notifyListeners();
  }

  void increaseQuantity(String name) {
    final index = _items.indexWhere((item) => item.name == name);
    if (index >= 0) {
      _items[index] = _items[index].copyWith(
        quantity: _items[index].quantity + 1,
      );
      notifyListeners();
    }
  }

  void decreaseQuantity(String name) {
    final index = _items.indexWhere((item) => item.name == name);
    if (index >= 0 && _items[index].quantity > 1) {
      _items[index] = _items[index].copyWith(
        quantity: _items[index].quantity - 1,
      );
      notifyListeners();
    }
  }

  int get totalPrice =>
      _items.fold(0, (sum, item) => sum + item.price * item.quantity);

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}