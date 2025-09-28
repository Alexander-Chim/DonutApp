import 'package:flutter/material.dart';

import '../util/smoothie_tile.dart';

// Definimos el tipo de la función para mayor claridad
typedef AddItemCallback =
    void Function(String name, String price, Color color, String imagePath);

class SmoothieTab extends StatelessWidget {
  // 1. AÑADIMOS LA PROPIEDAD DE LA FUNCIÓN DE CALLBACK
  final AddItemCallback addItemToCart;

  // list of smoothies
  List smoothiesOnSale = [
    // [ smoothieFlavor, smoothiePrice, smoothieColor, imageName ]
    ["Malteada Fresa", "4", Colors.blue, "lib/images/mal_fre.png"],
    ["Malteada Choco", "4", Colors.red, "lib/images/choco_mal.png"],
    ["Suprema", "7", Colors.purple, "lib/images/esp_mal.png"],
    ["Smoothie Crema", "3", Colors.brown, "lib/images/fra_cre.png"],
  ];

  // 2. RECIBIMOS LA FUNCIÓN EN EL CONSTRUCTOR
  SmoothieTab({super.key, required this.addItemToCart});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: smoothiesOnSale.length,
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.5,
      ),
      itemBuilder: (context, index) {
        // Obtenemos los datos del smoothie actual para pasarlos a la función
        String flavor = smoothiesOnSale[index][0];
        String price = smoothiesOnSale[index][1];
        Color color = smoothiesOnSale[index][2];
        String imagePath = smoothiesOnSale[index][3];

        return SmoothieTile(
          smoothieFlavor: flavor,
          smoothiePrice: price,
          smoothieColor: color,
          imageName: imagePath,

          // 3. PASAMOS LA FUNCIÓN AL SmoothieTile
          onAddToCart: () {
            addItemToCart(flavor, price, color, imagePath);
          },
        );
      },
    );
  }
}
