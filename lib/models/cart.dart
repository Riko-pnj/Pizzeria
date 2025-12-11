import 'package:flutter/foundation.dart';
import 'package:pizzeria/models/pizza.dart';
import 'package:pizzeria/models/cart_item.dart';

class Cart extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  // Ajouter une pizza
  void addProduct(Pizza pizza) {
    int index = _items.indexWhere((item) => item.pizza.id == pizza.id);
    if (index != -1) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(pizza, 1));
    }
    notifyListeners();
  }

  void removeProduct(CartItem cartItem) {
    if (cartItem.quantity > 1) {
      cartItem.quantity--;
    } else {
      _items.remove(cartItem);
    }
    notifyListeners();
  }

  // Total HT
  double totalHt() {
    return _items.fold(0.0, (sum, item) => sum + item.total);
  }

  // TVA 20%
  double tva() {
    return totalHt() * 0.20;
  }

  // Total TTC
  double totalPrice() {
    return totalHt() + tva();
  }

  // Nombre total d'articles
  int totalItems() {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }

  // Vider le panier
  void clear() {
    _items.clear();
    notifyListeners();
  }
}