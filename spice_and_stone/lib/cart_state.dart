import 'package:flutter/foundation.dart';
import 'models.dart';

class CartController extends ChangeNotifier {
  // Singleton pattern for easy access
  static final CartController _instance = CartController._internal();
  factory CartController() => _instance;
  CartController._internal();

  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => _items.fold(0, (sum, item) => sum + item.total);

  double get deliveryFee => _items.isEmpty ? 0 : 350.0;

  double get total => subtotal + deliveryFee;

  void addItem(Dish dish, int quantity) {
    int index = _items.indexWhere((item) => item.dish.id == dish.id);
    if (index >= 0) {
      _items[index].quantity += quantity;
    } else {
      _items.add(CartItem(dish: dish, quantity: quantity));
    }
    notifyListeners();
  }

  void removeItem(String dishId) {
    _items.removeWhere((item) => item.dish.id == dishId);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
