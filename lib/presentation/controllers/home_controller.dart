import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:recipee_app/data/models/filters_model.dart';
import 'package:recipee_app/domain/usecases/get_feed_data_usecase.dart';

import '../../domain/entities/category_entity.dart';
import '../../domain/entities/new_recipe_entity.dart';
import '../../domain/entities/recipe_entity.dart';
import '../../domain/entities/user_entity.dart';


class HomeController extends GetxController {
  final GetFeedDataUseCase _getFeedDataUseCase;

  HomeController(this._getFeedDataUseCase);

  var user = Rx<UserEntity?>(null);
  var categories = <CategoryEntity>[].obs;
  var recipes = <RecipeEntity>[].obs;
  var newRecipes = <NewRecipeEntity>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;
  var filters = FiltersModel(searchPlaceholder: "Search...").obs;

  @override
  void onInit() {
    super.onInit();
    developer.log("initiated home data");
    loadHomeData();
  }

  Future<void> loadHomeData() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final feedData = await _getFeedDataUseCase.call();

      user.value = feedData.user;
      categories.value = feedData.categories;
      recipes.value = feedData.recipes;
      newRecipes.value = feedData.newRecipes;

      developer.log("Home data loaded successfully");
    } catch (e) {
      developer.log("Error loading home data", error: e);
      errorMessage.value = 'Failed to load data. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  void selectCategory(int id) {
    categories.value = categories.map((cat) {
      return CategoryEntity(
        id: cat.id,
        name: cat.name,
        selected: cat.id == id,
      );
    }).toList();
  }

  void toggleBookmark(int recipeId) {
    final index = recipes.indexWhere((r) => r.id == recipeId);
    if (index != -1) {
      final old = recipes[index];
      recipes[index] = RecipeEntity(
        id: old.id,
        name: old.name,
        rating: old.rating,
        time: old.time,
        isBookmarked: !old.isBookmarked,
        image: old.image,
      );
      recipes.refresh();
    }
  }

  bool isBookmarked(int recipeId) {
    final recipe = recipes.firstWhereOrNull((r) => r.id == recipeId);
    return recipe?.isBookmarked ?? false;
  }

  @override
  Future<void> refresh() async {
    await loadHomeData();
  }
}