import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/api.dart';
import '../widgets/meal_card.dart';
import 'meal_details.dart';

class MealsScreen extends StatefulWidget {
  final String category;

  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final ApiService _apiService = ApiService();
  List<Meal> _meals = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  void _loadMeals() async {
    final meals = await _apiService.listMealsByCategory(widget.category);
    setState(() {
      _meals = meals;
      _isLoading = false;
    });
  }

  void _search(String query) async {
    if (query.trim().isEmpty) {
      _loadMeals();
      return;
    }
    final meals = await _apiService.searchMeals(query.trim(), widget.category);
    setState(() {
      _meals = meals;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              style: const TextStyle(color: Color(0xFF0A1F44), fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                hintText: 'Search meals',
                hintStyle: const TextStyle(color: Color(0xFF0A1F44)),
                prefixIcon: const Icon(Icons.search, color: Color(0xFF0A1F44)),
                filled: true,
                fillColor: Colors.blue.shade200,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFF0A1F44), width: 3),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFF0A1F44), width: 3),
                ),
              ),
              onSubmitted: _search,
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 4,
                mainAxisSpacing: 4,
                childAspectRatio: 0.85,
              ),
              itemCount: _meals.length,
              itemBuilder: (context, index) {
                final meal = _meals[index];
                return MealCard(
                  meal: meal,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MealDetailScreen(mealId: meal.id),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}