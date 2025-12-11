import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:pizzeria/models/pizza.dart';
import 'package:pizzeria/models/option_item.dart';
import 'package:pizzeria/models/cart.dart';
import 'package:pizzeria/ui/share/pizzeria_style.dart';

class PizzaDetails extends StatefulWidget {
  final Pizza pizza;
  final bool isLarge;

  const PizzaDetails({super.key, required this.pizza, this.isLarge = false});

  @override
  State<PizzaDetails> createState() => _PizzaDetailsState();
}

class _PizzaDetailsState extends State<PizzaDetails> {
  @override
  void initState() {
    super.initState();
    if (widget.isLarge) {
      int largeIndex = Pizza.tailles.indexWhere((t) => t.name == 'Large');
      if (largeIndex != -1) {
        widget.pizza.taille = largeIndex;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PizzeriaStyle.backgroundColor,
      body: Column(
        children: [
          _buildHeroImage(context),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTitleSection(),
                  _buildInfoSection(),
                  _buildOptionsGrid(),
                  const SizedBox(height: 100), // Espace pour le footer fixe
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: _buildFloatingFooter(context),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildHeroImage(BuildContext context) {
    return Stack(
      children: [
        Hero(
          tag: 'pizza-${widget.pizza.id}',
          child: Container(
            height: MediaQuery.of(context).size.height * 0.4,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    widget.pizza.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Image.asset(
                        'assets/images/pizzas/${widget.pizza.image}',
                        fit: BoxFit.cover,
                      );
                    },
                  ),
                  // Gradient subtil pour lisibilite
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.2),
                          Colors.transparent,
                          Colors.black.withOpacity(0.3),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Bouton retour
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.arrow_back_ios_new, size: 18),
                  ),
                ),
                // Badge XL si pizza large
                if (widget.isLarge)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: PizzeriaStyle.accentColor,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.verified, color: Colors.white, size: 16),
                        const SizedBox(width: 6),
                        const Text(
                          'FORMAT XL',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTitleSection() {
    return Container(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.pizza.title,
                  style: PizzeriaStyle.pageTitleTextStyle.copyWith(fontSize: 32),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.star, color: PizzeriaStyle.accentColor, size: 18),
                    const SizedBox(width: 4),
                    Text(
                      '4.8',
                      style: PizzeriaStyle.regularTextStyle.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      ' (120 avis)',
                      style: PizzeriaStyle.subHeaderTextStyle,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: PizzeriaStyle.primaryGradient,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: PizzeriaStyle.primaryColor.withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Text(
              '${widget.pizza.total.toStringAsFixed(2)}€',
              style: PizzeriaStyle.priceTextStyle.copyWith(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24.0),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: PizzeriaStyle.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.restaurant_menu,
                  color: PizzeriaStyle.primaryColor,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Ingredients',
                style: PizzeriaStyle.headerTextStyle.copyWith(fontSize: 18),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            widget.pizza.garniture,
            style: PizzeriaStyle.regularTextStyle.copyWith(
              fontSize: 15,
              height: 1.6,
              color: PizzeriaStyle.textLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionsGrid() {
    return Container(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Personnalisez',
            style: PizzeriaStyle.headerTextStyle.copyWith(fontSize: 22),
          ),
          const SizedBox(height: 20),

          // Option Pate
          _buildModernOptionCard(
            'Type de pate',
            Icons.circle_outlined,
            _buildDropDownPates(),
          ),
          const SizedBox(height: 16),

          // Option Taille
          _buildModernOptionCard(
            'Taille',
            Icons.photo_size_select_large,
            widget.isLarge
                ? Center(
              child: Chip(
                avatar: Icon(Icons.check_circle, color: Colors.white, size: 18),
                label: const Text(
                  'Large (fixe)',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                backgroundColor: PizzeriaStyle.accentColor,
              ),
            )
                : _buildDropDownTailles(),
          ),
          const SizedBox(height: 16),

          // Option Sauce
          _buildModernOptionCard(
            'Sauce',
            Icons.water_drop_outlined,
            _buildDropDownSauces(),
          ),
        ],
      ),
    );
  }

  Widget _buildModernOptionCard(String title, IconData icon, Widget content) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: PizzeriaStyle.primaryColor.withOpacity(0.1),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: PizzeriaStyle.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: PizzeriaStyle.primaryColor, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: PizzeriaStyle.headerTextStyle.copyWith(fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 16),
          content,
        ],
      ),
    );
  }

  Widget _buildFloatingFooter(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width - 32,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total',
                    style: PizzeriaStyle.subHeaderTextStyle.copyWith(fontSize: 14),
                  ),
                  Text(
                    NumberFormat.currency(symbol: '€', locale: 'fr_FR').format(widget.pizza.total),
                    style: PizzeriaStyle.priceTotalTextStyle.copyWith(fontSize: 28),
                  ),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 16.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: PizzeriaStyle.primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      context.read<Cart>().addProduct(widget.pizza);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Row(
                            children: [
                              const Icon(Icons.check_circle, color: Colors.white),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text('${widget.pizza.title} ajoutee'),
                              ),
                            ],
                          ),
                          backgroundColor: PizzeriaStyle.success,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          margin: const EdgeInsets.only(bottom: 100, left: 16, right: 16),
                        ),
                      );
                      Navigator.pop(context);
                    },
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shopping_bag, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Ajouter',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDropDownPates() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: PizzeriaStyle.backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButton<OptionItem>(
        isExpanded: true,
        value: Pizza.pates[widget.pizza.pate],
        items: _buildDropDownItem(Pizza.pates),
        onChanged: (item) {
          setState(() {
            widget.pizza.pate = Pizza.pates.indexOf(item!);
          });
        },
        underline: const SizedBox(),
        icon: Icon(Icons.keyboard_arrow_down, color: PizzeriaStyle.primaryColor),
      ),
    );
  }

  Widget _buildDropDownTailles() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: PizzeriaStyle.backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButton<OptionItem>(
        isExpanded: true,
        value: Pizza.tailles[widget.pizza.taille],
        items: _buildDropDownItem(Pizza.tailles),
        onChanged: (item) {
          setState(() {
            widget.pizza.taille = Pizza.tailles.indexOf(item!);
          });
        },
        underline: const SizedBox(),
        icon: Icon(Icons.keyboard_arrow_down, color: PizzeriaStyle.primaryColor),
      ),
    );
  }

  Widget _buildDropDownSauces() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: PizzeriaStyle.backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButton<OptionItem>(
        isExpanded: true,
        value: Pizza.sauces[widget.pizza.sauce],
        items: _buildDropDownItem(Pizza.sauces),
        onChanged: (item) {
          setState(() {
            widget.pizza.sauce = Pizza.sauces.indexOf(item!);
          });
        },
        underline: const SizedBox(),
        icon: Icon(Icons.keyboard_arrow_down, color: PizzeriaStyle.primaryColor),
      ),
    );
  }

  List<DropdownMenuItem<OptionItem>> _buildDropDownItem(List<OptionItem> list) {
    return list.map((item) {
      return DropdownMenuItem<OptionItem>(
        value: item,
        child: Text(
          '${item.name}${item.supplement != 0 ? ' (+${item.supplement}€)' : ''}',
          style: PizzeriaStyle.regularTextStyle.copyWith(fontWeight: FontWeight.w500),
        ),
      );
    }).toList();
  }
}
