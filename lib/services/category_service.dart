import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:recept_book/models/category.dart';

Future<Category> fetchCategories() async {
  final response = await http.get(
    Uri.parse('https://www.themealdb.com/api/json/v1/1/categories.php'),
  );

  if (response.statusCode == 200) {
    return Category.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  } else {
    throw Exception('Failed to load categories');
  }
}
