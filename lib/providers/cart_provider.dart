import 'package:flutter/material.dart';
import '../models/product_model.dart';
class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  List<CartItem> get items => List.unmodifiable(_items);
  int get itemCount => _items.length;
  int get totalQuantity =>
      _items.fold(0, (sum, item) => sum + item.quantity);
  double get totalPrice =>
      _items.fold(0.0, (sum, item) => sum + item.totalPrice);
  String get formattedTotalPrice => '\$${totalPrice.toStringAsFixed(0)}';
  bool isInCart(int productId) {
    return _items.any((item) => item.product.id == productId);
  }
  int getQuantity(int productId) {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index == -1) return 0;
    return _items[index].quantity;
  }
  void addToCart(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }
  void removeFromCart(int productId) {
    _items.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }
  void updateQuantity(int productId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(productId);
      return;
    }
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index != -1) {
      _items[index].quantity = quantity;
      notifyListeners();
    }
  }
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
