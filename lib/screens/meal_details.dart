import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/meal_detail.dart';
import '../services/api.dart';

class MealDetailScreen extends StatefulWidget {
  final String? mealId;

  const MealDetailScreen({super.key, this.mealId});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final ApiService _apiService = ApiService();
  MealDetail? _meal;

  @override
  void initState() {
    super.initState();
    _loadMeal();
  }

  void _loadMeal() async {
    MealDetail? meal;
    if (widget.mealId == null) {
      meal = await _apiService.loadRandomRecipeOfTheDay();
    } else {
      meal = await _apiService.loadMealDetail(widget.mealId!);
    }
    setState(() {
      _meal = meal;
    });
  }

  Widget _sectionCard(String title, Widget child) {
    return Card(
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Color(0xFF0A1F44), width: 3),
        borderRadius: BorderRadius.circular(12),
      ),
      color: Colors.blue.shade200,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                title,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0A1F44)),
              ),
            ),
            const SizedBox(height: 8),
            child,
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_meal == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final meal = _meal!;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.mealId == null ? 'Random recipe' : meal.name),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            shape: RoundedRectangleBorder(
              side: const BorderSide(color: Color(0xFF0A1F44), width: 3),
              borderRadius: BorderRadius.circular(12),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.network(meal.image),
          ),
          const SizedBox(height: 16),
          Text(
            meal.name,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0A1F44)),
          ),
          const SizedBox(height: 16),
          _sectionCard(
            'Ingredients',
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final ingredient in meal.ingredients)
                  Text('• $ingredient', style: const TextStyle(fontSize: 15)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _sectionCard(
            'Instructions',
            Text(meal.instructions, style: const TextStyle(fontSize: 15, height: 1.4)),
          ),
          const SizedBox(height: 16),
          if (meal.youtube.isNotEmpty)
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade200,
                foregroundColor: const Color(0xFF0A1F44),
                side: const BorderSide(color: Color(0xFF0A1F44), width: 3),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              label: const Text('Watch on YouTube', style: TextStyle(fontWeight: FontWeight.bold)),
              onPressed: () {
                launchUrl(Uri.parse(meal.youtube), mode: LaunchMode.externalApplication);
              },
            ),
        ],
      ),
    );
  }
}