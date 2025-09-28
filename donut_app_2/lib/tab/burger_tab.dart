import 'package:flutter/material.dart';

import '../util/burger_tile.dart';

// Definimos el tipo de la función para mayor claridad
typedef AddItemCallback =
    void Function(String name, String price, Color color, String imagePath);

class BurgerTab extends StatelessWidget {
  // 1. AÑADIMOS LA PROPIEDAD DE LA FUNCIÓN DE CALLBACK
  final AddItemCallback addItemToCart;

  // list of burgers
  List burgersOnSale = [
    // [ burgerFlavor, burgerPrice, burgerColor, imageName ]
    ["Normal Burger", "3", Colors.blue, "lib/images/burguer.png"],
    ["Double Burger", "4", Colors.red, "lib/images/burguer_doble.png"],
    ["Special Burger", "6", Colors.purple, "lib/images/burger_esp.png"],
    ["Chik Burger", "5", Colors.brown, "lib/images/burger_chik.png"],
  ];

  // 2. RECIBIMOS LA FUNCIÓN EN EL CONSTRUCTOR
  BurgerTab({super.key, required this.addItemToCart});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: burgersOnSale.length,
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.5,
      ),
      itemBuilder: (context, index) {
        // Obtenemos los datos del burger actual
        String flavor = burgersOnSale[index][0];
        String price = burgersOnSale[index][1];
        Color color = burgersOnSale[index][2];
        String imagePath = burgersOnSale[index][3];

        return BurgerTile(
          burgerFlavor: flavor,
          burgerPrice: price,
          burgerColor: color,
          imageName: imagePath,

          // 3. PASAMOS LA FUNCIÓN AL BurgerTile
          // Definimos qué pasa cuando se presiona el botón de 'Agregar' en el Tile.
          onAddToCart: () {
            addItemToCart(flavor, price, color, imagePath);
          },
        );
      },
    );
  }
}
