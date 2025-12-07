import '../entities/category_entity.dart';
import '../entities/new_recipe_entity.dart';
import '../entities/recipe_entity.dart';
import '../entities/user_entity.dart';
import '../repositories/recipe_repository.dart';

class FeedData {
  final UserEntity user;
  final List<CategoryEntity> categories;
  final List<RecipeEntity> recipes;
  final List<NewRecipeEntity> newRecipes;

  FeedData({
    required this.user,
    required this.categories,
    required this.recipes,
    required this.newRecipes,
  });
}

class GetFeedDataUseCase {
  final RecipeRepository _repository;

  GetFeedDataUseCase(this._repository);

  Future<FeedData> call() async {
    final user = await _repository.getUser();
    final categories = await _repository.getCategories();
    final recipes = await _repository.getRecipes();
    final newRecipes = await _repository.getNewRecipes();

    return FeedData(
      user: user,
      categories: categories,
      recipes: recipes,
      newRecipes: newRecipes,
    );
  }
}