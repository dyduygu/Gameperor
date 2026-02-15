import 'package:flutter/material.dart';
import '../data/oyun_data.dart';
import '../models/game.dart';
import 'detail_screen.dart';

class CartScreen extends StatelessWidget {
  static const routeName = "/cart";

  final Map<String, int> cart;
  final List<Game> favorites;
  final void Function(Game) addToCart;
  final void Function(Game) decreaseFromCart;
  final void Function(Game) removeFromCart;
  final void Function(Game) toggleFavorite;
  final double Function() getTotalPrice;

  const CartScreen({
    super.key,
    required this.cart,
    required this.favorites,
    required this.addToCart,
    required this.decreaseFromCart,
    required this.removeFromCart,
    required this.toggleFavorite,
    required this.getTotalPrice,
  });

  @override
  Widget build(BuildContext context) {
    final cartItems = cart.entries.toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Sepetim"), centerTitle: true),
      body: cartItems.isEmpty
          ? const Center(
              child: Text("Sepetiniz boş 🛒", style: TextStyle(fontSize: 18)),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final entry = cartItems[index];
                      final game = dataGames.firstWhere(
                        (g) => g.id == entry.key,
                      );
                      final quantity = entry.value;

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        child: ListTile(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailScreen(
                                  game: game,
                                  cart: cart,
                                  addToCart: addToCart,
                                  removeFromCart: removeFromCart,
                                  toggleFavorite: toggleFavorite,
                                  isFavorite: favorites.contains(game),
                                ),
                              ),
                            );
                          },
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              game.imageUrl,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                          ),
                          title: Text(game.title),
                          subtitle: Text("${game.price} ₺  x  $quantity"),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => removeFromCart(game),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    border: Border(top: BorderSide(color: Colors.grey)),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "Toplam: ${getTotalPrice().toStringAsFixed(0)} ₺",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Ödeme sistemi yakında 💳"),
                              ),
                            );
                          },
                          child: const Text("Satın Al"),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
