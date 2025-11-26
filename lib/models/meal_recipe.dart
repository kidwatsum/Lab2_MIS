class MealRecipe {
  final String idMeal;
  final String strMeal;
  final String strInstructions;
  final String strMealThumb;
  final String strYoutube;
  final Map<String, String> ingredients;

  MealRecipe({
    required this.idMeal,
    required this.strMeal,
    required this.strInstructions,
    required this.strMealThumb,
    required this.strYoutube,
    required this.ingredients,
  });

  factory MealRecipe.fromJson(Map<String, dynamic> json) {
    final Map<String, String> ingredientsMap = {};

    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        ingredientsMap[ingredient] = measure ?? "";
      }
    }

    return MealRecipe(
      idMeal: json['idMeal'],
      strMeal: json['strMeal'],
      strInstructions: json['strInstructions'],
      strMealThumb: json['strMealThumb'],
      strYoutube: json['strYoutube'] ?? "",
      ingredients: ingredientsMap,
    );
  }
}
