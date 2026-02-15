import 'package:flutter/material.dart';
import '../models/game.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatefulWidget {
  static const routeName = "/favorites";

  final List<Game> favorites;
  final Map<String, int> cart;
  final Function(Game) toggleFavorite;
  final Function(Game) addToCart;
  final Function(Game) removeFromCart;

  const FavoriteScreen({
    super.key,
    required this.favorites,
    required this.cart,
    required this.toggleFavorite,
    required this.addToCart,
    required this.removeFromCart,
  });

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favoriler")),
      body: widget.favorites.isEmpty
          ? const Center(
              child: Text("Favori yok", style: TextStyle(fontSize: 18)),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: widget.favorites.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.65,
              ),
              itemBuilder: (ctx, index) {
                final game = widget.favorites[index];
                final isInCart = widget.cart.containsKey(game.id);

                return Card(
                  elevation: 4,
                  child: Column(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailScreen(
                                  game: game,
                                  cart: widget.cart,
                                  addToCart: widget.addToCart,
                                  removeFromCart: widget.removeFromCart,
                                  toggleFavorite: widget.toggleFavorite,
                                  isFavorite: widget.favorites.contains(game),
                                ),
                              ),
                            );
                            setState(() {});
                          },
                          child: Image.network(
                            game.imageUrl,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          children: [
                            Text(
                              game.title,
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text("${game.price} ₺"),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.grey.shade200,
                                  ),
                                  child: IconButton(
                                    onPressed: () {
                                      widget.toggleFavorite(game);
                                      setState(() {});
                                    },
                                    icon: const Icon(
                                      Icons.favorite,
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: SizedBox(
                                    height: 40,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: isInCart
                                            ? const Color.fromARGB(
                                                255,
                                                184,
                                                184,
                                                184,
                                              )
                                            : const Color.fromARGB(
                                                255,
                                                183,
                                                137,
                                                255,
                                              ),
                                      ),
                                      onPressed: () {
                                        if (isInCart) {
                                          widget.removeFromCart(game);
                                        } else {
                                          widget.addToCart(game);
                                        }
                                        setState(() {});

                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            behavior: SnackBarBehavior.floating,
                                            duration: const Duration(
                                              seconds: 1,
                                            ),
                                            content: Text(
                                              isInCart
                                                  ? "Sepetten çıkarıldı"
                                                  : "Sepete eklendi",
                                            ),
                                          ),
                                        );
                                      },
                                      child: FittedBox(
                                        child: Text(
                                          isInCart ? "Sepette" : "Sepete Ekle",
                                          style: const TextStyle(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
