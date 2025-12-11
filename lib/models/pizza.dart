import 'package:pizzeria/models/option_item.dart';

class Pizza {
  int id;
  String title;
  String image;
  String garniture;
  double price;
  int pate = 0;
  int taille = 0;
  int sauce = 0;
  double rating;
  int reviewCount;

  Pizza(
      this.id,
      this.title,
      this.image,
      this.garniture,
      this.price, {
        this.rating = 4.5,
        this.reviewCount = 50,
      });

  static List<OptionItem> pates = [
    OptionItem(0, 'Fine', 0),
    OptionItem(1, 'Epaisse', 0.50),
    OptionItem(2, 'Cheesy crust', 1.50),
  ];

  static List<OptionItem> tailles = [
    OptionItem(0, 'Petite', 0),
    OptionItem(1, 'Moyenne', 1.50),
    OptionItem(2, 'Large', 2.50),
  ];

  static List<OptionItem> sauces = [
    OptionItem(0, 'Tomate', 0),
    OptionItem(1, 'Creme', 0),
    OptionItem(2, 'Barbecue', 0.50),
    OptionItem(3, 'Piquante', 0.50),
  ];

  double get total {
    return price +
        pates[pate].supplement +
        tailles[taille].supplement +
        sauces[sauce].supplement;
  }

  factory Pizza.fromJson(Map<String, dynamic> json) {
    return Pizza(
      json['id'] as int,
      json['title'] as String,
      json['image'] as String,
      json['garniture'] as String,
      (json['price'] as num).toDouble(),
      rating: json['rating'] != null ? (json['rating'] as num).toDouble() : 4.5,
      reviewCount: json['reviewCount'] != null ? json['reviewCount'] as int : 50,
    );
  }
}
