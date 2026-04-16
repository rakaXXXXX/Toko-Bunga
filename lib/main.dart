import 'package:flutter/material.dart';
import 'screens/home_screens.dart';
import 'screens/catalog_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/details_screens.dart';
import 'widgets/bottom_navbar.dart';

void main() {
  runApp(const FloristApp());
}

class FloristApp extends StatefulWidget {
  const FloristApp({super.key});

  @override
  State<FloristApp> createState() => _FloristAppState();
}

class _FloristAppState extends State<FloristApp> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Florist',
      theme: ThemeData(primarySwatch: Colors.purple, useMaterial3: true),
      home: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: const [
            HomeScreen(),
            CatalogScreen(selectedCategory: ''),
            ChatScreen(),
            CartScreen(cart: []),
          ],
        ),
        bottomNavigationBar: BottomNavbar(
          currentIndex: _currentIndex,
          onIndexChanged: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
        ),
      ),
      routes: {'/details': (context) => const ProductDetailScreen(product: {})},
    );
  }
}
