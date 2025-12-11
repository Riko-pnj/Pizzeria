import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pizzeria/models/cart.dart';
import 'package:pizzeria/ui/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => Cart(),
      child: MaterialApp(
        title: 'Pizzeria',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFD32F2F)),
          useMaterial3: true,
          fontFamily: 'Roboto',
        ),
        home: Home(),
      ),
    );
  }
}