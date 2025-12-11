import 'package:flutter/material.dart';
import 'package:pizzeria/ui/share/pizzeria_style.dart';
import 'dart:math';

class ConfirmationPage extends StatefulWidget {
  final double totalAmount;
  final int itemCount;

  const ConfirmationPage({
    super.key,
    required this.totalAmount,
    required this.itemCount,
  });

  @override
  State<ConfirmationPage> createState() => _ConfirmationPageState();
}

class _ConfirmationPageState extends State<ConfirmationPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  late String _orderNumber;

  @override
  void initState() {
    super.initState();
    _orderNumber = _generateOrderNumber();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _generateOrderNumber() {
    final random = Random();
    return 'PZ${DateTime.now().year}${random.nextInt(9999).toString().padLeft(4, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PizzeriaStyle.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ScaleTransition(
                          scale: _scaleAnimation,
                          child: Container(
                            width: 140,
                            height: 140,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  PizzeriaStyle.success,
                                  PizzeriaStyle.success.withOpacity(0.8),
                                ],
                              ),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: PizzeriaStyle.success.withOpacity(0.4),
                                  blurRadius: 30,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.check_circle_outline,
                              size: 80,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),

                        FadeTransition(
                          opacity: _fadeAnimation,
                          child: Column(
                            children: [
                              Text(
                                'Commande validee!',
                                style: PizzeriaStyle.pageTitleTextStyle.copyWith(
                                  fontSize: 32,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Votre commande a ete enregistree\navec succes',
                                style: PizzeriaStyle.subHeaderTextStyle.copyWith(
                                  fontSize: 16,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 40),

                              Container(
                                padding: const EdgeInsets.all(24),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(24),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.08),
                                      blurRadius: 20,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                            color: PizzeriaStyle.primaryColor.withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: Icon(
                                            Icons.receipt_long,
                                            color: PizzeriaStyle.primaryColor,
                                            size: 24,
                                          ),
                                        ),
                                        const SizedBox(width: 16),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Numero de commande',
                                              style: PizzeriaStyle.subHeaderTextStyle,
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              _orderNumber,
                                              style: PizzeriaStyle.headerTextStyle.copyWith(
                                                fontSize: 20,
                                                letterSpacing: 1.2,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    const Padding(
                                      padding: EdgeInsets.symmetric(vertical: 20),
                                      child: Divider(),
                                    ),
                                    _buildInfoRow(
                                      Icons.shopping_bag_outlined,
                                      'Articles',
                                      '${widget.itemCount}',
                                    ),
                                    const SizedBox(height: 16),
                                    _buildInfoRow(
                                      Icons.euro,
                                      'Montant total',
                                      '${widget.totalAmount.toStringAsFixed(2)}€',
                                    ),
                                    const SizedBox(height: 16),
                                    _buildInfoRow(
                                      Icons.access_time,
                                      'Temps de preparation',
                                      '25-30 min',
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 32),

                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: PizzeriaStyle.accentColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: PizzeriaStyle.accentColor.withOpacity(0.3),
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.info_outline,
                                      color: PizzeriaStyle.accentColor,
                                      size: 24,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        'Vous recevrez une notification quand votre commande sera prete',
                                        style: PizzeriaStyle.regularTextStyle.copyWith(
                                          color: PizzeriaStyle.textDark,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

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
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  child: const Text(
                    'Retour au menu',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: PizzeriaStyle.textLight, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Text(label, style: PizzeriaStyle.regularTextStyle),
        ),
        Text(
          value,
          style: PizzeriaStyle.headerTextStyle.copyWith(fontSize: 16),
        ),
      ],
    );
  }
}
