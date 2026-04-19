enum FoodCategory {
  salad,
  pizza,
  beverages,
  snacks,
}

class Food {
  final String id;
  final String name;
  final double price;
  final String description;
  final String imageUrl;
  final int kCal;
  final int grams;
  final int proteinns;
  final int carbs;
  final FoodCategory category;
  final bool isHit;

  Food({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.kCal,
    required this.grams,
    required this.proteinns,
    required this.carbs,
    required this.category,
    required this.isHit,
  });
}
