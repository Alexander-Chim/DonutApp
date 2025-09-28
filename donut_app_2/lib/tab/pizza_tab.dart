import 'package:flutter/material.dart';

import '../util/pizza_tile.dart';

// Definimos el tipo de la función para mayor claridad
typedef AddItemCallback =
    void Function(String name, String price, Color color, String imagePath);

class PizzaTab extends StatelessWidget {
  // 1. AÑADIMOS LA PROPIEDAD DE LA FUNCIÓN DE CALLBACK
  final AddItemCallback addItemToCart;

  // list of pizzas
  List pizzasOnSale = [
    // [ pizzaFlavor, pizzaPrice, pizzaColor, imageName ]
    ["Peperoni", "10", Colors.blue, "lib/images/pizza_pe.png"],
    ["Peperoni con Pimiento", "12", Colors.red, "lib/images/pe_chi.png"],
    ["Mexicana", "13", Colors.purple, "lib/images/mexicana.png"],
    ["Suprema", "15", Colors.brown, "lib/images/suprema.png"],
  ];

  // 2. RECIBIMOS LA FUNCIÓN EN EL CONSTRUCTOR
  PizzaTab({super.key, required this.addItemToCart});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: pizzasOnSale.length,
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.5,
      ),
      itemBuilder: (context, index) {
        // Obtenemos los datos de la pizza actual para pasarlos a la función
        String flavor = pizzasOnSale[index][0];
        String price = pizzasOnSale[index][1];
        Color color = pizzasOnSale[index][2];
        String imagePath = pizzasOnSale[index][3];

        return PizzaTile(
          pizzaFlavor: flavor,
          pizzaPrice: price,
          pizzaColor: color,
          imageName: imagePath,

          // 3. PASAMOS LA FUNCIÓN AL PizzaTile
          onAddToCart: () {
            addItemToCart(flavor, price, color, imagePath);
          },
        );
      },
    );
  }
}
