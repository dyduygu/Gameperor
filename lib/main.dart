import 'package:flutter/material.dart';
import 'models/game.dart';
import 'data/oyun_data.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  List<Game> favorites = [];
  Map<String, int> cart = {};

  //favoriler
  void toggleFavorite(Game game) {
    setState(() {
      if (favorites.contains(game)) {
        favorites.remove(game);
      } else {
        favorites.add(game);
      }
    });
  }

  // sepete ekle
  void addToCart(Game game) {
    setState(() {
      if (!cart.containsKey(game.id)) {
        cart[game.id] = 1;
      }
    });
  }

  // azaltma ancak oyunda birden fazla ekleme mantıklı olmadığı için azaltmayı kullanmadım
  void decreaseFromCart(Game game) {
    setState(() {
      if (!cart.containsKey(game.id)) return;

      if (cart[game.id]! > 1) {
        cart[game.id] = cart[game.id]! - 1;
      } else {
        cart.remove(game.id);
      }
    });
  }

  //sil
  void removeFromCart(Game game) {
    setState(() {
      cart.remove(game.id);
    });
  }

  // sepet tutarı
  double getTotalPrice() {
    double total = 0;

    cart.forEach((gameId, quantity) {
      final game = dataGames.firstWhere((game) => game.id == gameId);
      total += game.price * quantity;
    });

    return total;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(
        favorites: favorites,
        cart: cart,
        toggleFavorite: toggleFavorite,
        addToCart: addToCart,
        decreaseFromCart: decreaseFromCart,
        removeFromCart: removeFromCart,
        getTotalPrice: getTotalPrice,
      ),
    );
  }
}
