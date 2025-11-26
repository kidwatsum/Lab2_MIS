import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:recept_book/models/meal.dart';

Future<Meal> fetchMeal(String mealName) async {
  final response = await http.get(
    Uri.parse('https://www.themealdb.com/api/json/v1/1/filter.php?c=$mealName'),
  );

  if (response.statusCode == 200) {
    return Meal.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  } else {
    throw Exception('Failed to load meal');
  }
}
