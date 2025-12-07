import 'package:recipee_app/data/models/serving_model.dart';

import '../../domain/entities/recipe_details_entity.dart';
import 'chef_model.dart';
import 'ingredient_model.dart';

class RecipeDetailsModel{
  final int id;
  final String title;
  final String image;
  final double rating;
  final String reviews;
  final String cookTime;
  bool isBookmarked;

  RecipeDetailsModel({
    required this.id,
    required this.title,
    required this.image,
    required this.rating,
    required this.reviews,
    required this.cookTime,
    required this.isBookmarked,
  });

  factory RecipeDetailsModel.fromJson(Map<String, dynamic> json) {
    return RecipeDetailsModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      image: json['image'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      reviews: json['reviews'] ?? '',
      cookTime: json['cook_time'] ?? '',
      isBookmarked: json['is_bookmarked'] ?? false,
    );
  }
  RecipeDetailsEntity toEntity({
    required ChefModel chef,
    required ServingModel serving,
    required List<IngredientModel> ingredients,
  }) {
    return RecipeDetailsEntity(
      id: id,
      title: title,
      image: image,
      rating: rating,
      reviews: reviews,
      cookTime: cookTime,
      isBookmarked: isBookmarked,
      chef: chef.toEntity(),
      serving: serving.toEntity(),
      ingredients: ingredients.map((i) => i.toEntity()).toList(),
    );
  }
}