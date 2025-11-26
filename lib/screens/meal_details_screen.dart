import 'package:flutter/material.dart';
import 'package:recept_book/models/meal_recipe.dart';
import 'package:recept_book/services/api_service.dart';
import 'package:url_launcher/url_launcher.dart';

class MealDetailsScreen extends StatefulWidget {
  final String mealId;

  const MealDetailsScreen({super.key, required this.mealId});

  @override
  State<MealDetailsScreen> createState() => _MealDetailsScreenState();
}

class _MealDetailsScreenState extends State<MealDetailsScreen> {
  MealRecipe? recipe;

  @override
  void initState() {
    super.initState();
    loadRecipe();
  }

  Future<void> loadRecipe() async {
    final data = await fetchMealById(widget.mealId);
    setState(() => recipe = data);
  }

  @override
  Widget build(BuildContext context) {
    if (recipe == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: Text(recipe!.strMeal)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(recipe!.strMealThumb),

            const SizedBox(height: 16),
            const Text(
              "Ingredients",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            ...recipe!.ingredients.entries.map((e) {
              return Text("• ${e.key} — ${e.value}");
            }),

            const SizedBox(height: 20),
            const Text(
              "Instructions",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            Text(recipe!.strInstructions),

            if (recipe!.strYoutube.isNotEmpty) ...[
              const SizedBox(height: 25),
              Center(
                child: ElevatedButton(
                  child: const Text("Watch on YouTube"),
                  onPressed: () async {
                    final url = Uri.parse(recipe!.strYoutube);
                    if (await canLaunchUrl(url)) {
                      launchUrl(url);
                    }
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
