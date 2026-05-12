class RecipeModel {
  final int id;
  final String name;
  final List<String> ingredients;
  final List<String> instructions;
  final int prepTimeMinutes;
  final int cookTimeMinutes;
  final int servings;
  final String difficulty;
  final String cuisine;
  final int caloriesPerServing;
  final List<String> tags;
  final int userId;
  final String image;
  final double rating;
  final int reviewCount;
  final List<String> mealType;

  RecipeModel({
    required this.id,
    required this.name,
    required this.ingredients,
    required this.instructions,
    required this.prepTimeMinutes,
    required this.cookTimeMinutes,
    required this.servings,
    required this.difficulty,
    required this.cuisine,
    required this.caloriesPerServing,
    required this.tags,
    required this.userId,
    required this.image,
    required this.rating,
    required this.reviewCount,
    required this.mealType,
  });

  // تحويل JSON القادم من API إلى Model
  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    return RecipeModel(
      id: _toInt(json['id']),
      name: (json['name'] ?? 'Recipe').toString(),
      ingredients: _toStringList(json['ingredients']),
      instructions: _toStringList(json['instructions']),
      prepTimeMinutes: _toInt(json['prepTimeMinutes']),
      cookTimeMinutes: _toInt(json['cookTimeMinutes']),
      // تعيين عدد الحصص إلى 1 إذا لم يتم توفيره أو إذا كان غير صالح
      servings: _toInt(json['servings'], defaultValue: 1),
      difficulty: (json['difficulty'] ?? 'Easy').toString(),
      // تعيين نوع المطبخ إلى "International" إذا لم يتم توفيره أو إذا كان غير صالح
      cuisine: (json['cuisine'] ?? 'International').toString(),
      // تعيين السعرات الحرارية لكل حصة إلى 0 إذا لم يتم توفيرها أو إذا كانت غير صالحة
      caloriesPerServing: _toInt(json['caloriesPerServing']),
      //
      tags: _toStringList(json['tags']),
      userId: _toInt(json['userId']),
      image: (json['image'] ?? '').toString(),
      rating: _toDouble(json['rating'], defaultValue: 4.5),
      reviewCount: _toInt(json['reviewCount']),
      mealType: _toStringList(json['mealType']),
    );
  }

// تحويل قيمة إلى قائمة من السلاسل
  static List<String> _toStringList(dynamic value) {
    if (value == null) {
      return [];
    }

    if (value is List) {
      return value.map((item) => item.toString()).toList();
    }

    return [value.toString()];
  }

  static int _toInt(dynamic value, {int defaultValue = 0}) {
    if (value is int) {
      return value;
    }

    if (value is double) {
      return value.toInt();
    }

    if (value is String) {
      return int.tryParse(value) ?? defaultValue;
    }

    return defaultValue;
  }

  static double _toDouble(dynamic value, {double defaultValue = 0}) {
    if (value is double) {
      return value;
    }

    if (value is int) {
      return value.toDouble();
    }

    if (value is String) {
      return double.tryParse(value) ?? defaultValue;
    }

    return defaultValue;
  }
}
