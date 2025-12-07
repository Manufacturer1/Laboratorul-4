
import 'dart:developer' as developer;
import 'package:get/get.dart';
import 'package:recipee_app/data/models/tab_model.dart';

import '../../domain/entities/chef_entity.dart';
import '../../domain/entities/ingredient_entity.dart';
import '../../domain/entities/recipe_details_entity.dart';
import '../../domain/entities/serving_entity.dart';
import '../../domain/usecases/get_recipe_details_usecase.dart';


class DetailsPageController extends GetxController {
  final GetRecipeDetailsUseCase _getRecipeDetailsUseCase;
  var tabs = <TabModel>[].obs;
  var activeTabIndex = 0.obs;

  DetailsPageController(this._getRecipeDetailsUseCase);

  var isLoading = true.obs;
  var errorMessage = ''.obs;
  var recipeDetails = Rx<RecipeDetailsEntity?>(null);


  @override
  void onInit() {
    super.onInit();
    loadDetails();
  }

  Future<void> loadDetails() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final details = await _getRecipeDetailsUseCase.call();
      recipeDetails.value = details;

      developer.log("Recipe details loaded successfully");
    } catch (e) {
      developer.log("Error loading recipe details: $e");
      errorMessage.value = 'Failed to load recipe details. Please try again.';
    } finally {
      isLoading.value = false;
    }
  }

  // getters
  RecipeDetailsEntity? get recipe => recipeDetails.value;
  ChefEntity? get chef => recipeDetails.value?.chef;
  ServingEntity? get serving => recipeDetails.value?.serving;
  List<IngredientEntity> get ingredients => recipeDetails.value?.ingredients ?? [];

  /// Toggle bookmark
  void toggleBookmark() {
    if (recipeDetails.value != null) {
      final current = recipeDetails.value!;
      recipeDetails.value = RecipeDetailsEntity(
        id: current.id,
        title: current.title,
        image: current.image,
        rating: current.rating,
        reviews: current.reviews,
        cookTime: current.cookTime,
        isBookmarked: !current.isBookmarked,
        chef: current.chef,
        serving: current.serving,
        ingredients: current.ingredients,
      );
    }
  }

  /// Switch tab
  void switchTab(int index) {
    activeTabIndex.value = index;

    for (var i = 0; i < tabs.length; i++) {
      tabs[i].active = (i == index);
    }
    tabs.refresh();
  }

  /// Toggle follow chef
  void toggleFollowChef() {
    if (recipeDetails.value != null) {
      final current = recipeDetails.value!;
      final currentChef = current.chef;

      final updatedChef = ChefEntity(
        name: currentChef.name,
        profileImage: currentChef.profileImage,
        location: currentChef.location,
        isFollowing: !currentChef.isFollowing,
      );

      recipeDetails.value = RecipeDetailsEntity(
        id: current.id,
        title: current.title,
        image: current.image,
        rating: current.rating,
        reviews: current.reviews,
        cookTime: current.cookTime,
        isBookmarked: current.isBookmarked,
        chef: updatedChef,
        serving: current.serving,
        ingredients: current.ingredients,
      );
    }
  }
  @override
  Future<void> refresh() async {
    if (recipeDetails.value != null) {
      await loadDetails();
    }
  }
}