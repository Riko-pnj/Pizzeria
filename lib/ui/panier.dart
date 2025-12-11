import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:pizzeria/models/cart.dart';
import 'package:pizzeria/models/cart_item.dart';
import 'package:pizzeria/ui/share/pizzeria_style.dart';
import 'package:pizzeria/ui/confirmation.dart';
import 'package:pizzeria/ui/widgets/image_with_placeholder.dart';

class Panier extends StatelessWidget {
  const Panier({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PizzeriaStyle.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                gradient: PizzeriaStyle.primaryGradient,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
                boxShadow: [
                  BoxShadow(
                    color: PizzeriaStyle.primaryColor.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        size: 20,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Icon(Icons.shopping_bag, color: Colors.white, size: 28),
                  const SizedBox(width: 12),
                  Text(
                    'Mon Panier',
                    style: PizzeriaStyle.pageTitleTextStyle.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Consumer<Cart>(
                builder: (context, cart, child) {
                  if (cart.items.isEmpty) {
                    return _buildEmptyCart();
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.all(20.0),
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      return _buildCartItem(cart.items[index], cart, context);
                    },
                  );
                },
              ),
            ),

            Consumer<Cart>(
              builder: (context, cart, child) {
                if (cart.items.isEmpty) return const SizedBox();
                return Container(
                  padding: const EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 30,
                        offset: const Offset(0, -10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: PizzeriaStyle.backgroundColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Sous-total', style: PizzeriaStyle.regularTextStyle),
                                Text(
                                  NumberFormat.currency(symbol: '€', locale: 'fr_FR')
                                      .format(cart.totalHt()),
                                  style: PizzeriaStyle.regularTextStyle.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.info_outline,
                                      size: 16,
                                      color: PizzeriaStyle.textLight,
                                    ),
                                    const SizedBox(width: 6),
                                    Text('TVA (20%)', style: PizzeriaStyle.subHeaderTextStyle),
                                  ],
                                ),
                                Text(
                                  NumberFormat.currency(symbol: '€', locale: 'fr_FR')
                                      .format(cart.tva()),
                                  style: PizzeriaStyle.subHeaderTextStyle,
                                ),
                              ],
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 16.0),
                              child: Divider(height: 1),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total TTC',
                                  style: PizzeriaStyle.headerTextStyle.copyWith(fontSize: 20),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: PizzeriaStyle.primaryGradient,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    NumberFormat.currency(symbol: '€', locale: 'fr_FR')
                                        .format(cart.totalPrice()),
                                    style: PizzeriaStyle.priceTotalTextStyle.copyWith(
                                      color: Colors.white,
                                      fontSize: 22,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: PizzeriaStyle.primaryColor,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
                          ),
                          onPressed: () {
                            final totalAmount = cart.totalPrice();
                            final itemCount = cart.totalItems();

                            // Vider le panier
                            cart.clear();

                            // Naviguer vers la page de confirmation
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ConfirmationPage(
                                  totalAmount: totalAmount,
                                  itemCount: itemCount,
                                ),
                              ),
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.check_circle_outline, size: 24),
                              const SizedBox(width: 12),
                              Text(
                                'VALIDER MA COMMANDE',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  PizzeriaStyle.primaryColor.withOpacity(0.1),
                  PizzeriaStyle.primaryColor.withOpacity(0.05),
                ],
              ),
              shape: BoxShape.circle,
            ),
            child: Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: PizzeriaStyle.primaryColor.withOpacity(0.2),
                    blurRadius: 20,
                  ),
                ],
              ),
              child: Icon(
                Icons.shopping_bag_outlined,
                size: 80,
                color: PizzeriaStyle.primaryColor,
              ),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            'Votre panier est vide',
            style: PizzeriaStyle.headerTextStyle.copyWith(fontSize: 22),
          ),
          const SizedBox(height: 12),
          Text(
            'Ajoutez des pizzas delicieuses\npour commencer votre commande',
            style: PizzeriaStyle.subHeaderTextStyle,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildCartItem(CartItem item, Cart cart, BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          ImageWithPlaceholder(
            imageUrl: item.pizza.image,
            assetFallback: 'assets/images/pizzas/${item.pizza.image}',
            width: 100,
            height: 100,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              bottomLeft: Radius.circular(20),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.pizza.title,
                    style: PizzeriaStyle.headerTextStyle.copyWith(fontSize: 17),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      gradient: PizzeriaStyle.primaryGradient,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${item.pizza.total.toStringAsFixed(2)} €',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Container(
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: PizzeriaStyle.backgroundColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(
                    item.quantity == 1 ? Icons.delete_outline : Icons.remove,
                    size: 20,
                  ),
                  onPressed: () => cart.removeProduct(item),
                  color: PizzeriaStyle.primaryColor,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${item.quantity}',
                    style: PizzeriaStyle.headerTextStyle.copyWith(fontSize: 16),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add, size: 20),
                  onPressed: () => cart.addProduct(item.pizza),
                  color: PizzeriaStyle.primaryColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
