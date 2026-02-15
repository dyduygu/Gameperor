class Game {
  final String id;
  final String title;
  final double price;
  final String imageUrl;
  final String description;
  final String genre;
  final String size;

  Game({
    required this.id,
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.description,
    required this.genre,
    required this.size,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Game && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
