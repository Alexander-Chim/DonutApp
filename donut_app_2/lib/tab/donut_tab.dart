import 'package:flutter/material.dart';

import '../util/donut_tile.dart';

// Definimos el tipo de la función para mayor claridad (tomado del BurgerTab modificado)
typedef AddItemCallback =
    void Function(String name, String price, Color color, String imagePath);

class DonutTab extends StatelessWidget {
  // 1. AÑADIMOS LA PROPIEDAD DE LA FUNCIÓN DE CALLBACK
  final AddItemCallback addItemToCart;

  // list of donuts
  List donutsOnSale = [
    // [ donutFlavor, donutPrice, donutColor, imageName ]
    ["Ice Cream", "2", Colors.blue, "lib/images/icecream_donut.png"],
    ["Strawberry", "3", Colors.red, "lib/images/strawberry_donut.png"],
    ["Grape Ape", "2", Colors.purple, "lib/images/grape_donut.png"],
    ["Choco", "3", Colors.brown, "lib/images/chocolate_donut.png"],
  ];

  // 2. RECIBIMOS LA FUNCIÓN EN EL CONSTRUCTOR
  DonutTab({super.key, required this.addItemToCart});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: donutsOnSale.length,
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.5,
      ),
      itemBuilder: (context, index) {
        // Obtenemos los datos del donut actual para pasarlos a la función
        String flavor = donutsOnSale[index][0];
        String price = donutsOnSale[index][1];
        Color color = donutsOnSale[index][2];
        String imagePath = donutsOnSale[index][3];

        return DonutTile(
          donutFlavor: flavor,
          donutPrice: price,
          donutColor: color,
          imageName: imagePath,

          // 3. PASAMOS LA FUNCIÓN AL DonutTile
          // Definimos qué pasa cuando se presiona el botón de 'Agregar' en el Tile.
          onAddToCart: () {
            addItemToCart(flavor, price, color, imagePath);
          },
        );
      },
    );
  }
}
