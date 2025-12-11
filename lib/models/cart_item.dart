import 'package:pizzeria/models/pizza.dart';

class CartItem {
  final Pizza pizza;
  int quantity;

  CartItem(this.pizza, this.quantity);

  double get total {
    return pizza.total * quantity;
  }
}