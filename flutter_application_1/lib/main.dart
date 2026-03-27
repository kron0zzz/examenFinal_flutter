import 'package:flutter/material.dart';
import 'product_detail_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Maquillaje App',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto', // O la fuente que prefieras
        scaffoldBackgroundColor: Colors.white,
      ),
      // Definimos las rutas para trabajar en equipo
      initialRoute: '/',
      routes: {
        '/': (context) => const ProductDetailPage(),
        '/cart': (context) => const CartPagePlaceholder(), // La pantalla de tu compañero
      },
    );
  }
}

// Pantalla temporal de tu compañero (Placeholder)
class CartPagePlaceholder extends StatelessWidget {
  const CartPagePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Carrito de Compras")),
      body: const Center(child: Text("Aquí va la ventana de mi compañero 🚀")),
    );
  }
}