import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:recept_book/models/meal_recipe.dart';

Future<MealRecipe> fetchMeal() async {
  final response = await http.get(
    Uri.parse('https://www.themealdb.com/api/json/v1/1/random.php'),
  );

  if (response.statusCode == 200) {
    return MealRecipe.fromJson(
      jsonDecode(response.body) as Map<String, dynamic>,
    );
  } else {
    throw Exception('Failed to load random recipe');
  }
}
