class MealCategory {
  String id;
  String name;
  String image;
  String description;

  MealCategory({
    required this.id,
    required this.name,
    required this.image,
    required this.description,
  });

  MealCategory.fromJson(Map<String, dynamic> data)
      : id = data['idCategory'],
        name = data['strCategory'],
        image = data['strCategoryThumb'],
        description = data['strCategoryDescription'];
}