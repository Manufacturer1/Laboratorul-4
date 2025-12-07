import 'package:recipee_app/domain/entities/serving_entity.dart';

import 'chef_entity.dart';
import 'ingredient_entity.dart';

class RecipeDetailsEntity {
  final int id;
  final String title;
  final String image;
  final double rating;
  final String reviews;
  final String cookTime;
  final bool isBookmarked;
  final ChefEntity chef;
  final ServingEntity serving;
  final List<IngredientEntity> ingredients;

  RecipeDetailsEntity({
    required this.id,
    required this.title,
    required this.image,
    required this.rating,
    required this.reviews,
    required this.cookTime,
    required this.isBookmarked,
    required this.chef,
    required this.serving,
    required this.ingredients,
  });
}