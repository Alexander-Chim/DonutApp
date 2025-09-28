import 'package:donut_app_2/pages/cart_page.dart';
import 'package:donut_app_2/util/my_tab.dart';
import 'package:flutter/material.dart';

import '../tab/burger_tab.dart';
import '../tab/donut_tab.dart';
import '../tab/pancake_tab.dart';
import '../tab/pizza_tab.dart';
import '../tab/smoothie_tab.dart';

// Modelo CartItem (debe ser el mismo que te envié antes, solo lo incluyo para contexto)
class CartItem {
  final String name;
  final String price;
  final Color color;
  final String imagePath;

  CartItem({
    required this.name,
    required this.price,
    required this.color,
    required this.imagePath,
  });
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<CartItem> _cartItems = [];

  void _addItemToCart(
    String name,
    String price,
    Color color,
    String imagePath,
  ) {
    setState(() {
      _cartItems.add(
        CartItem(name: name, price: price, color: color, imagePath: imagePath),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$name fue agregado al carrito!'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // my tabs
  List<Widget> myTabs = const [
    MyTab(iconPath: 'lib/icons/donut.png'),
    MyTab(iconPath: 'lib/icons/burger.png'),
    MyTab(iconPath: 'lib/icons/smoothie.png'),
    MyTab(iconPath: 'lib/icons/pancakes.png'),
    MyTab(iconPath: 'lib/icons/pizza.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: myTabs.length,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: Padding(
            padding: const EdgeInsets.only(left: 24.0),
            child: IconButton(
              icon: Icon(Icons.menu, color: Colors.grey[800], size: 36),
              onPressed: () {
                // open drawer
              },
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 24.0),
              child: Stack(
                // Usamos Stack para superponer el contador
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.shopping_cart,
                      color: Colors.grey[800],
                      size: 36,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CartPage(cartItems: _cartItems),
                        ),
                      ).then((_) {
                        // Cuando regresamos del carrito, actualizamos la UI por si se eliminaron items.
                        setState(() {});
                      });
                    },
                  ),
                  if (_cartItems
                      .isNotEmpty) // Solo muestra el contador si hay items
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 20,
                          minHeight: 20,
                        ),
                        child: Text(
                          '${_cartItems.length}', // Muestra el número de items
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 36.0,
                vertical: 18,
              ),
              child: Row(
                children: [
                  Text(
                    'I want to eat',
                    style: TextStyle(fontSize: 24, color: Colors.grey[600]),
                  ),
                  const Text(
                    ' EAT',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            TabBar(tabs: myTabs),
            Expanded(
              child: TabBarView(
                children: [
                  DonutTab(addItemToCart: _addItemToCart),
                  BurgerTab(addItemToCart: _addItemToCart),
                  SmoothieTab(addItemToCart: _addItemToCart),
                  PancakeTab(addItemToCart: _addItemToCart),
                  PizzaTab(addItemToCart: _addItemToCart),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
