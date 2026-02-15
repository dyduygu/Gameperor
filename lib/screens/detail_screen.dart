import 'package:flutter/material.dart';
import '../models/game.dart';

class DetailScreen extends StatefulWidget {
  final Map<String, int> cart;
  final Game game;
  final Function(Game) addToCart;
  final Function(Game) removeFromCart;
  final Function(Game) toggleFavorite;
  final bool isFavorite;

  const DetailScreen({
    super.key,
    required this.game,
    required this.cart,
    required this.addToCart,
    required this.removeFromCart,
    required this.toggleFavorite,
    required this.isFavorite,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late bool favorite;
  bool get isInCart => widget.cart.containsKey(widget.game.id);

  @override
  void initState() {
    super.initState();
    favorite = widget.isFavorite;
  }

  void handleFavorite() {
    widget.toggleFavorite(widget.game);
    setState(() {
      favorite = !favorite;
    });
  }

  Widget infoCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, size: 28, color: Colors.black87),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 243, 220, 255),
        iconTheme: const IconThemeData(color: Colors.black),
        title: Text(
          widget.game.title,
          style: const TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  widget.game.imageUrl,
                  height: 300,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 25),

              Text(
                widget.game.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                "${widget.game.price} ₺",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 25),

              //kart boyutlandırma
              Row(
                children: [
                  infoCard("Tür", widget.game.genre, Icons.category),
                  infoCard("Boyut", widget.game.size, Icons.storage),
                ],
              ),

              const SizedBox(height: 25),

              Text(
                widget.game.description,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 35),

              Row(
                children: [
                  // favoriler
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey.shade200,
                    ),
                    child: IconButton(
                      onPressed: () {
                        handleFavorite();

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            behavior: SnackBarBehavior.floating,
                            duration: const Duration(seconds: 1),
                            content: Text(
                              favorite
                                  ? "Favorilere eklendi"
                                  : "Favorilerden çıkarıldı",
                            ),
                          ),
                        );
                      },
                      icon: Icon(
                        favorite ? Icons.favorite : Icons.favorite_border,
                        color: Colors.red,
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  // sepete ekleme butonu
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isInCart
                              ? const Color.fromARGB(255, 184, 184, 184)
                              : const Color.fromARGB(255, 183, 137, 255),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          if (isInCart) {
                            widget.removeFromCart(widget.game);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Sepetten çıkarıldı"),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          } else {
                            widget.addToCart(widget.game);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Sepete eklendi"),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          }
                          setState(() {});
                        },
                        child: Text(
                          isInCart ? "Sepette" : "Sepete Ekle",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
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
      ),
    );
  }
}
