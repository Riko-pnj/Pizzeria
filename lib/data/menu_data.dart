import 'package:flutter/material.dart';
import 'package:pizzeria/models/menu.dart';

class MenuData {
  static List<Menu> buildList() {
    List<Menu> list = [];

    list.add(Menu(
      1,
      'Nos Pizzas',
      'pizza.png',
      Colors.red.shade800,
    ));

    list.add(Menu(
      2,
      'Nos Pizzas Larges',
      'pizza_large.png',
      Colors.red.shade600,
    ));

    list.add(Menu(
      3,
      'Nos Entrees',
      'entree.png',
      Colors.orange.shade800,
    ));

    list.add(Menu(
      4,
      'Nos Boissons',
      'boisson.png',
      Colors.blue.shade800,
    ));

    list.add(Menu(
      5,
      'Nos Desserts',
      'dessert.png',
      Colors.green.shade800,
    ));

    return list;
  }
}