import 'package:flutter/material.dart';

import '../util/pancake_tile.dart';

// Definimos el tipo de la función para mayor claridad
typedef AddItemCallback =
    void Function(String name, String price, Color color, String imagePath);

class PancakeTab extends StatelessWidget {
  // 1. AÑADIMOS LA PROPIEDAD DE LA FUNCIÓN DE CALLBACK
  final AddItemCallback addItemToCart;

  // list of pancakes
  List pancakesOnSale = [
    // [ pancakeFlavor, pancakePrice, pancakeColor, imageName ]
    ["Normales", "5", Colors.blue, "lib/images/normal.png"],
    ["Chocolate", "6", Colors.red, "lib/images/chocolate.png"],
    ["Integrales", "6", Colors.purple, "lib/images/free.png"],
    ["D'LUX", "8", Colors.brown, "lib/images/dlux.png"],
  ];

  // 2. RECIBIMOS LA FUNCIÓN EN EL CONSTRUCTOR
  PancakeTab({super.key, required this.addItemToCart});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: pancakesOnSale.length,
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.5,
      ),
      itemBuilder: (context, index) {
        // Obtenemos los datos del pancake actual para pasarlos a la función
        String flavor = pancakesOnSale[index][0];
        String price = pancakesOnSale[index][1];
        Color color = pancakesOnSale[index][2];
        String imagePath = pancakesOnSale[index][3];

        return PancakeTile(
          pancakeFlavor: flavor,
          pancakePrice: price,
          pancakeColor: color,
          imageName: imagePath,

          // 3. PASAMOS LA FUNCIÓN AL PancakeTile
          onAddToCart: () {
            addItemToCart(flavor, price, color, imagePath);
          },
        );
      },
    );
  }
}
