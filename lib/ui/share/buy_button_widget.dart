import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pizzeria/models/pizza.dart';
import 'package:pizzeria/models/cart.dart';
import 'package:pizzeria/ui/share/pizzeria_style.dart';

class BuyButtonWidget extends StatelessWidget {
  final Pizza pizza;

  const BuyButtonWidget({
    super.key,
    required this.pizza,
  });

  @override
  Widget build(BuildContext context) {
    var cart = Provider.of<Cart>(context, listen: false);

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red.shade800,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
      ),
      onPressed: () {
        cart.addProduct(pizza);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${pizza.title} ajoutee au panier'),
            duration: const Duration(seconds: 1),
          ),
        );
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.shopping_cart, size: 20),
          const SizedBox(width: 5),
          Text(
            'Commander',
            style: PizzeriaStyle.baseTextStyle.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }
}