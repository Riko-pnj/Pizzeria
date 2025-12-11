import 'package:flutter/material.dart';
import 'package:pizzeria/models/cart.dart';
import 'package:pizzeria/models/cart_item.dart';
import 'package:pizzeria/models/pizza.dart';
import 'package:intl/intl.dart';
import 'package:pizzeria/ui/share/pizzeria_style.dart';

class CartPage extends StatefulWidget {
  final Cart _cart;
  final Function _updateCart;

  const CartPage(this._cart, this._updateCart, {super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final NumberFormat _formatter = NumberFormat('0.00 €');

  void _update() {
    setState(() {
      widget._updateCart();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Mon Panier',
          style: PizzeriaStyle.headerTextStyle.copyWith(color: Colors.white),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: widget._cart.items.length,
              itemBuilder: (context, index) {
                return _buildCartItem(widget._cart.items[index]);
              },
            ),
          ),
          _buildCartTotal(),
        ],
      ),
    );
  }

  Widget _buildCartItem(CartItem item) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.pizza.title,
                  style: PizzeriaStyle.headerTextStyle.copyWith(fontSize: 18),
                ),
                Text(
                  '${Pizza.pates[item.pizza.pate].name}, ${Pizza.tailles[item.pizza.taille].name}',
                  style: PizzeriaStyle.subHeaderTextStyle,
                ),
                Text(
                  'Sauce: ${Pizza.sauces[item.pizza.sauce].name}',
                  style: PizzeriaStyle.subHeaderTextStyle,
                ),
              ],
            ),
          ),
          Column(
            children: [
              Text(
                '${_formatter.format(item.pizza.total)} x ${item.quantity}',
                style: PizzeriaStyle.baseTextStyle,
              ),
              const SizedBox(height: 5),
              Text(
                'Sous-Total: ${_formatter.format(item.pizza.total * item.quantity)}',
                style: PizzeriaStyle.priceTextStyle,
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: () {
              if (item.quantity > 1) {
                item.quantity--;
              } else {
                widget._cart.items.remove(item);
              }
              _update();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCartTotal() {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'TOTAL TTC',
                style: PizzeriaStyle.headerTextStyle.copyWith(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Text(
                _formatter.format(widget._cart.totalPrice()),
                style: PizzeriaStyle.priceTotalTextStyle.copyWith(fontSize: 24, color: Colors.red.shade800),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all<Color>(Colors.green.shade700),
                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                ),
                padding: WidgetStateProperty.all<EdgeInsets>(const EdgeInsets.symmetric(vertical: 15)),
              ),
              onPressed: widget._cart.totalItems() > 0 ? () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Validation de la commande... (Non implémenté)'),
                    duration: Duration(seconds: 2),
                  ),
                );
              } : null,
              child: Text(
                'VALIDER LE PANIER',
                style: PizzeriaStyle.baseTextStyle.copyWith(color: Colors.white, fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}