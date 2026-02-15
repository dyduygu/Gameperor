import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/oyun_data.dart';
import '../models/game.dart';
import 'detail_screen.dart';
import 'favorite_screen.dart';
import 'cart_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Game> favorites;
  final Map<String, int> cart;
  final void Function(Game) toggleFavorite;
  final void Function(Game) addToCart;
  final void Function(Game) decreaseFromCart;
  final void Function(Game) removeFromCart;
  final double Function() getTotalPrice;

  const HomeScreen({
    super.key,
    required this.favorites,
    required this.cart,
    required this.toggleFavorite,
    required this.addToCart,
    required this.decreaseFromCart,
    required this.removeFromCart,
    required this.getTotalPrice,
  });

  int getTotalItems() {
    int total = 0;
    cart.forEach((key, value) {
      total += value;
    });
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 243, 220, 255),
        centerTitle: true,
        elevation: 0,
        title: Text(
          "Gameperor",
          style: GoogleFonts.bungee(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: Colors.black,
            letterSpacing: 2,
          ),
        ),
      ),

      // orta
      body: Column(
        children: [
          // arama çubuğu
          Padding(
            padding: const EdgeInsets.all(12),
            child: GestureDetector(
              onTap: () {
                showSearch(
                  context: context,
                  delegate: GameSearchDelegate(
                    favorites: favorites,
                    cart: cart,
                    toggleFavorite: toggleFavorite,
                    addToCart: addToCart,
                    removeFromCart: removeFromCart,
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 10),
                    Text("Oyun ara...", style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ),
          ),

          // orta
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: dataGames.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.65,
              ),
              itemBuilder: (ctx, index) {
                final game = dataGames[index];

                return Card(
                  elevation: 4,
                  child: Column(
                    children: [
                      Expanded(
                        child: GestureDetector(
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
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: const Color.fromARGB(255, 255, 255, 255),
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                game.imageUrl,
                                fit: BoxFit.cover,
                                width: double.infinity,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(Icons.broken_image);
                                },
                              ),
                            ),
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
                                      toggleFavorite(game);
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          duration: const Duration(seconds: 1),
                                          content: Text(
                                            favorites.contains(game)
                                                ? "Favorilere eklendi"
                                                : "Favorilerden çıkarıldı",
                                          ),
                                        ),
                                      );
                                    },
                                    icon: Icon(
                                      favorites.contains(game)
                                          ? Icons.favorite
                                          : Icons.favorite_border,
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
                                        backgroundColor:
                                            cart.containsKey(game.id)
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
                                        if (cart.containsKey(game.id)) {
                                          removeFromCart(game);
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            const SnackBar(
                                              duration: Duration(seconds: 1),
                                              content: Text(
                                                "Sepetten çıkarıldı",
                                              ),
                                            ),
                                          );
                                        } else {
                                          addToCart(game);
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            const SnackBar(
                                              duration: Duration(seconds: 1),
                                              content: Text("Sepete eklendi"),
                                            ),
                                          );
                                        }
                                      },
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          cart.containsKey(game.id)
                                              ? "Sepette"
                                              : "Sepete Ekle",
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
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // favoriler
          FloatingActionButton(
            heroTag: "fav",
            mini: true,
            backgroundColor: Colors.white,
            elevation: 4,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FavoriteScreen(
                    favorites: favorites,
                    cart: cart,
                    toggleFavorite: toggleFavorite,
                    addToCart: addToCart,
                    removeFromCart: removeFromCart,
                  ),
                ),
              );
            },
            child: const Icon(Icons.favorite, color: Colors.red),
          ),

          const SizedBox(height: 12),

          // sepet
          FloatingActionButton(
            heroTag: "cart",
            backgroundColor: Colors.white,
            elevation: 6,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CartScreen(
                    cart: cart,
                    addToCart: addToCart,
                    favorites: favorites,
                    toggleFavorite: toggleFavorite,
                    decreaseFromCart: decreaseFromCart,
                    removeFromCart: removeFromCart,
                    getTotalPrice: getTotalPrice,
                  ),
                ),
              );
            },
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Icon(Icons.shopping_cart, color: Colors.black),
                if (cart.isNotEmpty)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        getTotalItems().toString(),
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.white,
                        ),
                      ),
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

// arama yap

class GameSearchDelegate extends SearchDelegate {
  final List<Game> favorites;
  final Function(Game) toggleFavorite;
  final Function(Game) addToCart;
  final Map<String, int> cart;
  final Function(Game) removeFromCart;

  GameSearchDelegate({
    required this.favorites,
    required this.toggleFavorite,
    required this.addToCart,
    required this.cart,
    required this.removeFromCart,
  });

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = dataGames.where((game) {
      return game.title.toLowerCase().contains(query.toLowerCase());
    }).toList();

    if (results.isEmpty) {
      return const Center(
        child: Text(
          "Üzgünüz, bu içerik henüz mevcut değil.",
          style: TextStyle(fontSize: 16),
        ),
      );
    }

    return buildGameGrid(context, results);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = dataGames.where((game) {
      return game.title.toLowerCase().contains(query.toLowerCase());
    }).toList();

    return buildGameGrid(context, suggestions);
  }

  //düzen

  Widget buildGameGrid(BuildContext context, List<Game> games) {
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: games.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.7,
      ),
      itemBuilder: (ctx, index) {
        final game = games[index];

        return Card(
          elevation: 5,
          child: Column(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    close(context, null);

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
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 5),
                    Text("${game.price} ₺"),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
