class MealDetail {
  String id;
  String name;
  String image;
  String instructions;
  List<String> ingredients;
  String youtube;

  MealDetail({
    required this.id,
    required this.name,
    required this.image,
    required this.instructions,
    required this.ingredients,
    required this.youtube,
  });

  MealDetail.fromJson(Map<String, dynamic> data)
      : id = data['idMeal'],
        name = data['strMeal'],
        image = data['strMealThumb'],
        instructions = data['strInstructions'] ?? 'No instructions provided.',
        youtube = data['strYoutube'] ?? '',
        ingredients = [] {
    for (int i = 1; i <= 20; i++) {
      String? ingredient = data['strIngredient$i'];
      String? measure = data['strMeasure$i'];
      if (ingredient != null && ingredient.trim().isNotEmpty) {
        ingredients.add('${measure?.trim() ?? ''} ${ingredient.trim()}'.trim());
      }
    }
  }
}