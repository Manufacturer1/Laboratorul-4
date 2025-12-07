import 'dart:developer' as developer;

import 'package:recipee_app/domain/repositories/recipe_repository.dart';

import '../../data/datasources/remote/recipe_api_service.dart';
import '../../data/models/category_model.dart';
import '../../data/models/chef_model.dart';
import '../../data/models/ingredient_model.dart';
import '../../data/models/new_recipe_model.dart';
import '../../data/models/recipe_details_model.dart';
import '../../data/models/recipe_model.dart';
import '../../data/models/serving_model.dart';
import '../../data/models/user_model.dart';
import '../entities/category_entity.dart';
import '../entities/new_recipe_entity.dart';
import '../entities/recipe_details_entity.dart';
import '../entities/recipe_entity.dart';
import '../entities/user_entity.dart';

class RecipeRepositoryImpl implements RecipeRepository {
final RecipeApiService _apiService;

RecipeRepositoryImpl(this._apiService);

@override
Future<UserEntity> getUser() async {
  try {
    final response = await _apiService.getFeed();
    final userModel = UserModel.fromJson(response['user']);
    return userModel.toEntity();
  } catch (e) {
    developer.log('Error fetching user: $e');
    rethrow;
  }
}

@override
Future<List<CategoryEntity>> getCategories() async {
  try {
    final response = await _apiService.getFeed();
    final categories = (response['filters']['categories'] as List)
        .map((json) => CategoryModel.fromJson(json))
        .toList();
    return categories.map((model) => model.toEntity()).toList();
  } catch (e) {
    developer.log('Error fetching categories: $e');
    rethrow;
  }
}

@override
Future<List<RecipeEntity>> getRecipes() async {
  try {
    final response = await _apiService.getFeed();
    final recipes = (response['recipes'] as List)
        .map((json) => RecipeModel.fromJson(json))
        .toList();
    return recipes.map((model) => model.toEntity()).toList();
  } catch (e) {
    developer.log('Error fetching recipes: $e');
    rethrow;
  }
}

@override
Future<List<NewRecipeEntity>> getNewRecipes() async {
  try {
    final response = await _apiService.getFeed();
    final newRecipes = (response['new_recipes'] as List)
        .map((json) => NewRecipeModel.fromJson(json))
        .toList();
    return newRecipes.map((model) => model.toEntity()).toList();
  } catch (e) {
    developer.log('Error fetching new recipes: $e');
    rethrow;
  }
}

@override
Future<RecipeDetailsEntity> getRecipeDetails() async {
  try {
    final response = await _apiService.getRecipeDetails(); // no recipeId

    final recipeModel = RecipeDetailsModel.fromJson(response['recipe']);
    final chefModel = ChefModel.fromJson(response['chef']);
    final servingModel = ServingModel.fromJson(response['serving']);
    final ingredientModels = (response['ingredients'] as List)
        .map((json) => IngredientModel.fromJson(json))
        .toList();

    return recipeModel.toEntity(
      chef: chefModel,
      serving: servingModel,
      ingredients: ingredientModels,
    );
  } catch (e) {
    developer.log('Error fetching recipe details: $e');
    rethrow;
  }
}

}