import 'package:pizzeria/models/pizza.dart';

class PizzaData {
  static List<Pizza> buildList() {
    List<Pizza> list = [];

    list.add(Pizza(
      1,
      'Barbecue',
      'Sauce BBQ fumée, poulet grillé, lardons, oignons rouges, mozzarella fondante',
      'pizza-bbq.jpg',
      11.50,
    ));

    list.add(Pizza(
      2,
      'Hawaïenne',
      'Sauce tomate, jambon de qualité, ananas frais, champignons, mozzarella',
      'pizza-hawai.jpg',
      10.50,
    ));

    list.add(Pizza(
      3,
      'Épinards',
      'Crème fraîche onctueuse, épinards frais, fromage de chèvre, ail, mozzarella',
      'pizza-spinach.jpg',
      10.00,
    ));

    list.add(Pizza(
      4,
      'Végétarienne',
      'Sauce tomate, poivrons tricolores, champignons, maïs, olives noires, oignons, mozzarella',
      'pizza-vegetable.jpg',
      9.50,
    ));

    list.add(Pizza(
      5,
      'Merguez',
      'Sauce tomate épicée, merguez artisanales, pepperoni, viande hachée, mozzarella',
      'pizza-merguez.png',
      12.50,
    ));

    list.add(Pizza(
      6,
      'Salami',
      'Sauce tomate maison, salami italien, tomates fraîches, origan, mozzarella',
      'pizza-salami.png',
      10.00,
    ));

    list.add(Pizza(
      7,
      'Frankfurt',
      'Sauce tomate, saucisses de Francfort, cornichons, oignons caramélisés, persil frais, mozzarella',
      'pizza-frankfurt.png',
      11.00,
    ));

    list.add(Pizza(
      8,
      'Câpres',
      'Sauce tomate, olives vertes et noires, câpres, champignons, poivrons, oignons, viande hachée, mozzarella',
      'pizza-capers.png',
      12.00,
    ));

    list.add(Pizza(
      9,
      'Saucisson',
      'Sauce tomate, saucisson sec artisanal, tomates cerises, mozzarella, herbes de Provence',
      'pizza-sausage.png',
      11.00,
    ));

    return list;
  }
}
